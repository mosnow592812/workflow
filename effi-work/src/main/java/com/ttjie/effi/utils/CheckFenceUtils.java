package com.ttjie.effi.utils;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ttjie.effi.dto.FenceSet;

import java.util.ArrayList;
import java.util.List;

public class CheckFenceUtils {
    private static final double offset_lat_value = 7e-3;
    private static final double offset_lon_value = 13e-3;

    public static void main(String[] args) throws JsonProcessingException {
        // 创建围栏（使用明确的经纬度顺序）
        ObjectMapper mapper =  new ObjectMapper();
        String json = "[{\"lat\":39.89476315869345,\"lon\":116.22470288916251},{\"lat\":39.89477684047897,\"lon\":116.22600094062456},{\"lat\":39.89477684047897,\"lon\":116.22713280556714},{\"lat\":39.8947977569849,\"lon\":116.22727204292104},{\"lat\":39.894853114214584,\"lon\":116.22739780569245},{\"lat\":39.89477699801214,\"lon\":116.22744272096794},{\"lat\":39.894735480047615,\"lon\":116.22782000928214},{\"lat\":39.89476315869345,\"lon\":116.22828712814733},{\"lat\":39.89474931937194,\"lon\":116.22880814534311},{\"lat\":39.894735480047615,\"lon\":116.2293111964287},{\"lat\":39.894721640720476,\"lon\":116.23008373916728},{\"lat\":39.8942509443873,\"lon\":116.23003433236437},{\"lat\":39.89365584653603,\"lon\":116.22976484071137},{\"lat\":39.89364200698913,\"lon\":116.2286778910443},{\"lat\":39.89268707145169,\"lon\":116.2286868740994},{\"lat\":39.89131708066707,\"lon\":116.22869136562682},{\"lat\":39.89090879880788,\"lon\":116.22863746729621},{\"lat\":39.89095016156686,\"lon\":116.22824670439951},{\"lat\":39.89099168184266,\"lon\":116.22726755139364},{\"lat\":39.89095723915663,\"lon\":116.22717322931496},{\"lat\":39.89092955896156,\"lon\":116.22699356821296},{\"lat\":39.89092955896156,\"lon\":116.22663424600897},{\"lat\":39.89092263891104,\"lon\":116.22596051687648},{\"lat\":39.891109480028035,\"lon\":116.22449627889522},{\"lat\":39.892050597849185,\"lon\":116.22459509250132},{\"lat\":39.893012462163426,\"lon\":116.22463102472172},{\"lat\":39.89384283767859,\"lon\":116.22466695694212},{\"lat\":39.89476315869345,\"lon\":116.22470288916251}]";
        List<FenceSet> fence = mapper.readValue(json,mapper.getTypeFactory().constructCollectionType(List.class, FenceSet.class));
        // 创建测试点（明确经纬度顺序）			116.214833,39.883218
        FenceSet testPoint = new FenceSet(	116.183973 + offset_lon_value,39.887705 + offset_lat_value); // 经度, 纬度
        // 执行判断
        FenceCheckResult result = CheckFenceUtils.isPointInFenceWithCoordinateCheck(testPoint, fence);
        result.printDebugInfo();
    }


    /**
     * 统一坐标格式的围栏判断
     */
    public static FenceCheckResult isPointInFenceWithCoordinateCheck(FenceSet testPoint, List<FenceSet> fence) {
        System.out.println(testPoint.toString());
        FenceCheckResult result = new FenceCheckResult();
//        testPoint.setLon(testPoint.getLon() + offset_lon_value);
//        testPoint.setLat(testPoint.getLat() + offset_lat_value);
        // 1. 验证坐标范围合理性
        if (!isValidCoordinate(testPoint) || !isValidFence(fence)) {
            result.setInFence(false);
            result.setMessage("坐标数据无效");
            return result;
        }

        result.setTestPoint(testPoint);
        result.setFencePoints(new ArrayList<>(fence));
        result.setFencePoints(fence);
        // 2. 边界框快速判断
        BoundingBox bbox = calculateBoundingBox(fence);
        result.setBoundingBox(bbox);

        if (!isPointInBoundingBox(testPoint, bbox)) {
            result.setInFence(false);
            result.setMessage("点在边界框外");
            return result;
        }
        result.addDebugStep("点在边界框内");

        // 3. 使用射线法精确判断
        return isPointInFenceDetailed(testPoint, fence, result);
    }

    /**
     * 详细的射线法实现
     */
    private static FenceCheckResult isPointInFenceDetailed(FenceSet point, List<FenceSet> fence, FenceCheckResult result) {
        int intersectCount = 0;
        List<Integer> intersectEdges = new ArrayList<>();

        for (int i = 0; i < fence.size(); i++) {
            FenceSet p1 = fence.get(i);
            FenceSet p2 = fence.get((i + 1) % fence.size());

            // 检查点是否在边上
            if (isPointOnSegment(point, p1, p2)) {
                result.setInFence(true);
                result.setMessage("点在多边形的边上");
                result.setEdgeIndex(i);
                return result;
            }

            // 射线法核心：从点向右发射水平射线，计算与边的交点
            if ((p1.getLat() > point.getLon()) != (p2.getLat() > point.getLat())) {
                // 计算交点经度
                double intersectLng = (p2.getLon() - p1.getLon()) *
                        (point.getLat() - p1.getLat()) /
                        (p2.getLat() - p1.getLat()) +
                        p1.getLon();

                if (point.getLon() < intersectLng) {
                    intersectCount++;
                    intersectEdges.add(i);
                }
            }
        }

        result.setInFence(intersectCount % 2 == 1);
        result.setIntersectCount(intersectCount);
        result.setIntersectEdges(intersectEdges);
        result.setMessage(String.format("射线法结果: 相交%d次 -> %s",
                intersectCount, (intersectCount % 2 == 1) ? "内部" : "外部"));

        return result;
    }

    /**
     * 验证坐标点有效性
     */
    private static boolean isValidCoordinate(FenceSet point) {
        return point.getLon() >= -180 && point.getLon() <= 180 &&
                point.getLat() >= -90 && point.getLat() <= 90;
    }

    /**
     * 验证围栏有效性
     */
    private static boolean isValidFence(List<FenceSet> fence) {
        if (fence == null || fence.size() < 3) return false;

        for (FenceSet p : fence) {
            if (!isValidCoordinate(p)) return false;
        }

        return true;
    }

    /**
     * 计算边界框
     */
    private static BoundingBox calculateBoundingBox(List<FenceSet> fence) {
        double minLng = Double.MAX_VALUE, maxLng = -Double.MAX_VALUE;
        double minLat = Double.MAX_VALUE, maxLat = -Double.MAX_VALUE;

        for (FenceSet p : fence) {
            minLng = Math.min(minLng, p.getLon());
            maxLng = Math.max(maxLng, p.getLon());
            minLat = Math.min(minLat, p.getLat());
            maxLat = Math.max(maxLat, p.getLat());
        }

        return new BoundingBox(minLng - offset_lon_value, maxLng + offset_lon_value, minLat - offset_lat_value, maxLat + offset_lat_value);
    }

    /**
     * 判断点是否在边界框内
     */
    private static boolean isPointInBoundingBox(FenceSet point, BoundingBox bbox) {
        return point.getLon() >= bbox.getMinLng() &&
                point.getLon() <= bbox.getMaxLng() &&
                point.getLat() >= bbox.getMinLat() &&
                point.getLat() <= bbox.getMaxLat();
    }

    /**
     * 判断点是否在线段上
     */
    private static boolean isPointOnSegment(FenceSet point, FenceSet p1, FenceSet p2) {
        // 检查边界框
        if (point.getLon() < Math.min(p1.getLon(), p2.getLon()) - 1e-12 ||
                point.getLon() > Math.max(p1.getLon(), p2.getLon()) + 1e-12 ||
                point.getLat() < Math.min(p1.getLat(), p2.getLat()) - 1e-12 ||
                point.getLat() > Math.max(p1.getLat(), p2.getLat()) + 1e-12) {
            return false;
        }

        // 检查共线性
        double cross = (p2.getLon() - p1.getLon()) * (point.getLat() - p1.getLat())
                - (p2.getLat() - p1.getLat()) * (point.getLon() - p1.getLon());

        if (Math.abs(cross) > 1e-12) return false;

        // 检查点是否在线段范围内
        double dot = (point.getLon() - p1.getLon()) * (p2.getLon() - p1.getLon())
                + (point.getLat() - p1.getLat()) * (p2.getLat() - p1.getLat());

        double lengthSquared = (p2.getLon() - p1.getLon()) * (p2.getLon() - p1.getLon())
                + (p2.getLat() - p1.getLat()) * (p2.getLat() - p1.getLat());

        return dot >= -1e-12 && dot <= lengthSquared + 1e-12;
    }

    // 结果类和边界框类
    public static class FenceCheckResult {
        private boolean inFence;
        private String message;
        private FenceSet testPoint;
        private List<FenceSet> fencePoints;
        private BoundingBox boundingBox;
        private int intersectCount;
        private List<Integer> intersectEdges;
        private int edgeIndex;
        private List<String> debugSteps = new ArrayList<>();

        // getters and setters
        public boolean isInFence() { return inFence; }
        public void setInFence(boolean inFence) { this.inFence = inFence; }

        public String getMessage() { return message; }
        public void setMessage(String message) { this.message = message; }

        public FenceSet getTestPoint() { return testPoint; }
        public void setTestPoint(FenceSet testPoint) { this.testPoint = testPoint; }

        public List<FenceSet> getFencePoints() { return fencePoints; }
        public void setFencePoints(List<FenceSet> fencePoints) { this.fencePoints = fencePoints; }

        public BoundingBox getBoundingBox() { return boundingBox; }
        public void setBoundingBox(BoundingBox boundingBox) { this.boundingBox = boundingBox; }

        public int getIntersectCount() { return intersectCount; }
        public void setIntersectCount(int intersectCount) { this.intersectCount = intersectCount; }

        public List<Integer> getIntersectEdges() { return intersectEdges; }
        public void setIntersectEdges(List<Integer> intersectEdges) { this.intersectEdges = intersectEdges; }

        public int getEdgeIndex() { return edgeIndex; }
        public void setEdgeIndex(int edgeIndex) { this.edgeIndex = edgeIndex; }

        public List<String> getDebugSteps() { return debugSteps; }
        public void addDebugStep(String step) { this.debugSteps.add(step); }

        public void printDebugInfo() {
            System.out.println("=== 电子围栏判断调试信息 ===");
            System.out.println("测试点: " + testPoint);
            System.out.println("围栏点数: " + fencePoints.size());
            System.out.println("边界框: 经度[" + boundingBox.getMinLng() + "~" + boundingBox.getMaxLng() +
                    "], 纬度[" + boundingBox.getMinLat() + "~" + boundingBox.getMaxLat() + "]");
            System.out.println("结果: " + message);
            System.out.println("是否在围栏内: " + inFence);

            if (!debugSteps.isEmpty()) {
                System.out.println("\n详细步骤:");
                for (String step : debugSteps) {
                    System.out.println("  " + step);
                }
            }
            System.out.println("==========================");
        }
    }

    public static class BoundingBox {
        private double minLng, maxLng, minLat, maxLat;

        public BoundingBox(double minLng, double maxLng, double minLat, double maxLat) {
            this.minLng = minLng;
            this.maxLng = maxLng;
            this.minLat = minLat;
            this.maxLat = maxLat;
        }

        public double getMinLng() { return minLng; }
        public double getMaxLng() { return maxLng; }
        public double getMinLat() { return minLat; }
        public double getMaxLat() { return maxLat; }
    }
}
