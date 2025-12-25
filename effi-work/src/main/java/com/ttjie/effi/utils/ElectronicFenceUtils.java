package com.ttjie.effi.utils;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ttjie.effi.dto.FenceSet;

import java.util.ArrayList;
import java.util.List;

/**
 * 电子围栏判断工具类
 * 使用射线法判断点是否在多边形内部
 */
public class ElectronicFenceUtils {

    private static final double offset_lat_value = 7e-3;
    private static final double offset_lon_value = 13e-3;

    /**
     * 判断点是否在电子围栏内【简易版】
     *
     * @param point    待判断的坐标点
     * @param fence    电子围栏坐标点列表（按顺序连接）
     * @return true-在围栏内，false-在围栏外
     */
    public static boolean isPointInFence(FenceSet point, List<FenceSet> fence) {
        point.setLon(point.getLon() + offset_lon_value);
        point.setLat(point.getLat() + offset_lat_value);
        if (fence == null || fence.size() < 3) {
            throw new IllegalArgumentException("电子围栏至少需要3个点");
        }
        BoundingBox bbox = calculateBoundingBox(fence);
//        int intersectCount = 0;
        int n = fence.size();

        for (int i = 0; i < n; i++) {
            FenceSet p1 = fence.get(i);
            FenceSet p2 = fence.get((i + 1) % n);

            // 检查点是否在多边形的边上
            if (isPointOnSegment(point, p1, p2)) {
                return true;
            }
            if((point.getLat() > bbox.getMinLat() && point.getLat() < bbox.getMaxLat())
                && (point.getLon() > bbox.getMinLng() && point.getLon() < bbox.getMaxLng())){
                return true;
            }
            // 坐标点是否在矩形围栏内
//            if ((p1.getLat() > point.getLat()) != (p2.getLat() > point.getLat())) {
//                double intersectLng = (p2.getLon() - p1.getLon()) * (point.getLat() - p1.getLat())
//                                    / (p2.getLat() - p1.getLat()) + p1.getLon();
//                if (point.getLon() < intersectLng) {
//                    intersectCount++;
//                }
//            }
        }
        return false;
    }

    /**
     * 判断点是否在线段上
     *
     * @param point 待判断的点
     * @param p1    线段端点1
     * @param p2    线段端点2
     * @return true-在线段上，false-不在线段上
     */
    private static boolean isPointOnSegment(FenceSet point, FenceSet p1, FenceSet p2) {
        // 先判断点是否在线段的边界矩形内
        if (point.getLon() < Math.min(p1.getLon(), p2.getLon()) ||
            point.getLon() > Math.max(p1.getLon(), p2.getLon()) ||
            point.getLat() < Math.min(p1.getLat(), p2.getLat()) || 
            point.getLat() > Math.max(p1.getLat(), p2.getLat())) {
            return false;
        }

        // 使用叉积判断三点共线，且点在线段上
        double crossProduct = (point.getLon() - p1.getLon()) * (p2.getLat() - p1.getLat())
                           - (point.getLat() - p1.getLat()) * (p2.getLon() - p1.getLon());

        // 考虑浮点数精度问题，使用一个很小的容差值
        return Math.abs(crossProduct) < 1e-10;
    }
    /**
     * 射线法【增强版】
     */
    public static FenceCheckResult isPointInFenceWithDebug(FenceSet point, List<FenceSet> fence) {
        FenceCheckResult result = new FenceCheckResult();

        if (fence == null || fence.size() < 3) {
            result.setInFence(false);
            result.setMessage("电子围栏至少需要3个点");
            return result;
        }
//        List<FenceSet> updateFence = handleFence(fence);
        // 调试信息
        result.setTestPoint(point);
        result.setFencePoints(new ArrayList<>(fence));

        // 1. 先检查边界框
        BoundingBox bbox = calculateBoundingBox(fence);
        result.setBoundingBox(bbox);

        if (!isPointInBoundingBox(point, bbox)) {
            result.setInFence(false);
            result.setMessage("点在边界框外");
            return result;
        }
        result.addDebugStep("点在边界框内");

        // 2. 检查是否在顶点上
        for (int i = 0; i < fence.size(); i++) {
            if (isSamePoint(point, fence.get(i))) {
                result.setInFence(true);
                result.setMessage("点与顶点重合");
                return result;
            }
        }

        // 3. 检查是否在边上
        for (int i = 0; i < fence.size(); i++) {
            FenceSet p1 = fence.get(i);
            FenceSet p2 = fence.get((i + 1) % fence.size());

            if (isPointOnSegmentDetailed(point, p1, p2)) {
                result.setInFence(true);
                result.setMessage("点在多边形的边上");
                result.setEdgeIndex(i);
                return result;
            }
            if((point.getLat() > bbox.getMinLat() && point.getLat() < bbox.getMaxLat())
                    && (point.getLon() > bbox.getMinLng() && point.getLon() < bbox.getMaxLng())){
                result.setInFence(true);
                result.setMessage("点在多边形的边内");
                result.setEdgeIndex(i);
                return result;
            }
        }

        // 4. 射线法核心逻辑
//        int intersectCount = 0;
//        List<Integer> intersectEdges = new ArrayList<>();
//
//        for (int i = 0; i < fence.size(); i++) {
//            FenceSet p1 = fence.get(i);
//            FenceSet p2 = fence.get((i + 1) % fence.size());
//
//            // 调试：打印当前处理的边
//            String edgeInfo = String.format("边%d: (%.6f,%.6f)->(%.6f,%.6f)",
//                    i, p1.getLon(), p1.getLat(), p2.getLon(), p2.getLat());
//            result.addDebugStep(edgeInfo);
//
//            if ((p1.getLat() > point.getLat()) != (p2.getLat() > point.getLat())) {
//                double offsetLon = p2.getLon() - p1.getLon();
//                double offsetLat = p2.getLat() - p1.getLat();
//
//                double intersectLng = (offsetLon) * (point.getLat() - p1.getLat())
//                        / (offsetLat) + p1.getLon();
//
//                String intersectInfo = String.format("  与边%d相交，交点的经度: %.6f", i, intersectLng);
//                result.addDebugStep(intersectInfo);
//
//                if (point.getLon() < intersectLng) {
//                    intersectCount++;
//                    intersectEdges.add(i);
//                    result.addDebugStep("  交点计数+1，当前计数: " + intersectCount);
//                }
//            }
//        }

//        result.setInFence(intersectCount % 2 == 1);
//        result.setIntersectCount(intersectCount);
//        result.setIntersectEdges(intersectEdges);
//        result.setMessage(String.format("射线法结果: 相交%d次 -> %s",
//                intersectCount, (intersectCount % 2 == 1) ? "内部" : "外部"));
        return result;
    }

    private static List<FenceSet> handleFence(List<FenceSet> fence){
        for (int i = 0; i < fence.size(); i++) {
            FenceSet p1 = fence.get(i);
            FenceSet p2 = fence.get((i + 1) % fence.size());
            double offsetLon = p2.getLon() - p1.getLon();
            double offsetLat = p2.getLat() - p1.getLat();
            if(offsetLon > 0 ){ // 经度向右
                p1.setLon(p1.getLon() - offset_lon_value);
                p1.setLat(p1.getLat() - offset_lat_value);
            }
            if(offsetLat > 0){ // 纬度向上
                p1.setLon(p1.getLon() + offset_lon_value);
                p1.setLat(p1.getLat() + offset_lat_value);
            }
            if(offsetLon < 0){ // 经度向左
                p1.setLon(p1.getLon() - offset_lon_value);
                p1.setLat(p1.getLat() + offset_lat_value);
            }
            if(offsetLat < 0){ // 纬度向下
                p1.setLon(p1.getLon() - offset_lon_value);
                p1.setLat(p1.getLat() - offset_lat_value);
            }
        }
        return fence;
    }


    // 辅助方法
    private static BoundingBox calculateBoundingBox(List<FenceSet> fence) {
        double minLng = Double.MAX_VALUE;
        double maxLng = -Double.MAX_VALUE;
        double minLat = Double.MAX_VALUE;
        double maxLat = -Double.MAX_VALUE;

        for (FenceSet p : fence) {
            minLng = Math.min(minLng, p.getLon());
            maxLng = Math.max(maxLng, p.getLon());
            minLat = Math.min(minLat, p.getLat());
            maxLat = Math.max(maxLat, p.getLat());
        }
        return new BoundingBox(minLng, maxLng, minLat, maxLat);
    }

    private static boolean isPointInBoundingBox(FenceSet point, BoundingBox bbox) {
        return point.getLon() >= bbox.getMinLng() && point.getLon() <= bbox.getMaxLng()
                && point.getLat() >= bbox.getMinLat() && point.getLat() <= bbox.getMaxLat();
    }

    private static boolean isSamePoint(FenceSet p1, FenceSet p2) {
        return Math.abs(p1.getLon() - p2.getLon()) < 1e-10
                && Math.abs(p1.getLat() - p2.getLat()) < 1e-10;
    }

    private static boolean isPointOnSegmentDetailed(FenceSet point, FenceSet p1, FenceSet p2) {
        // 检查点是否在线段的边界矩形内
        if (point.getLon() < Math.min(p1.getLon(), p2.getLon()) - 1e-10 ||
                point.getLon() > Math.max(p1.getLon(), p2.getLon()) + 1e-10 ||
                point.getLat() < Math.min(p1.getLat(), p2.getLat()) - 1e-10 ||
                point.getLat() > Math.max(p1.getLat(), p2.getLat()) + 1e-10) {
            return false;
        }

        // 使用叉积判断三点共线
        double crossProduct = (point.getLon() - p1.getLon()) * (p2.getLat() - p1.getLat())
                - (point.getLat() - p1.getLat()) * (p2.getLon() - p1.getLon());

        return Math.abs(crossProduct) < 1e-10;
    }

    // 测试示例
    public static void main(String[] args) throws JsonProcessingException {
//        // 创建一个矩形电子围栏

        ObjectMapper mapper =  new ObjectMapper();
        String json = "[{\"lat\":39.898392266000855,\"lon\":116.22200797263278},{\"lat\":39.89775568827549,\"lon\":116.22006763273123},{\"lat\":39.89746507472356,\"lon\":116.21990593773943},{\"lat\":39.897202137582376,\"lon\":116.21969034441703},{\"lat\":39.896081183624844,\"lon\":116.21947475109464},{\"lat\":39.895403066703636,\"lon\":116.21945678498444},{\"lat\":39.89498788974046,\"lon\":116.21943881887424},{\"lat\":39.89466958568519,\"lon\":116.21936695443344},{\"lat\":39.894309761915366,\"lon\":116.21925915777224},{\"lat\":39.893998374423795,\"lon\":116.21912441194576},{\"lat\":39.893610867998355,\"lon\":116.21907051361515},{\"lat\":39.89271129099702,\"lon\":116.21876508974177},{\"lat\":39.89220613869393,\"lon\":116.21863483544274},{\"lat\":39.89190166152056,\"lon\":116.21859890322234},{\"lat\":39.89159718298391,\"lon\":116.21850907267135},{\"lat\":39.890559177726615,\"lon\":116.21836534378976},{\"lat\":39.89057301790093,\"lon\":116.21775449604297},{\"lat\":39.89061453840697,\"lon\":116.21725144495738},{\"lat\":39.89062837857003,\"lon\":116.21691008886359},{\"lat\":39.8906282213335,\"lon\":116.21621390209356},{\"lat\":39.893852902543976,\"lon\":116.21779491979112},{\"lat\":39.89626093383709,\"lon\":116.21824407254611},{\"lat\":39.89788007934057,\"lon\":116.2182979708767},{\"lat\":39.89918090334877,\"lon\":116.22095695518624},{\"lat\":39.89886261892334,\"lon\":116.22153187071262},{\"lat\":39.898710395410504,\"lon\":116.22165763348403},{\"lat\":39.898392266000855,\"lon\":116.22200797263278},{\"lat\":39.898392266000855,\"lon\":116.22200797263278}]";
        List<FenceSet> fence = mapper.readValue(json,mapper.getTypeFactory().constructCollectionType(List.class, FenceSet.class));
//        System.out.println("电子围栏坐标点数：" + fence.size()); 116.215545,39.885412
        FenceSet insidePoint = new FenceSet(116.208342 + offset_lon_value, 39.892198 + offset_lat_value);
        // 增强版
        FenceCheckResult rayResult = isPointInFenceWithDebug(insidePoint, fence);
        rayResult.printDebugInfo();


//        // 测试点在围栏内 【简易版】
        FenceSet insidePoint1 = new FenceSet(116.215545, 39.885412);
        System.out.println("点在围栏内: " + isPointInFence(insidePoint1, fence));
//        System.out.println("点在围栏内: " + isPointInFenceByWinding(insidePoint, fence));
//
//        // 测试点在围栏外
//        FenceSet outsidePoint = new FenceSet(116.212615, 39.885608);
//        System.out.println("点在围栏外: " + isPointInFence(outsidePoint, fence));
//        System.out.println("点在围栏内: " + isPointInFenceByWinding(outsidePoint, fence));
//
//        // 测试点在边界上 39.894309761915366,"lon":116.21925915777224
//        FenceSet onEdgePoint = new FenceSet(116.21925915, 39.89430976);
//        System.out.println("点在边界上: " + isPointInFence(onEdgePoint, fence));
//        System.out.println("点在围栏内: " + isPointInFenceByWinding(onEdgePoint, fence));
    }

    // 结果封装类
    public static class FenceCheckResult {
        private boolean inFence;
        private String message;
        private FenceSet testPoint;
        private List<FenceSet> fencePoints;
        private BoundingBox boundingBox;
        private int intersectCount;
        private List<Integer> intersectEdges;
        private double totalAngle;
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

        public double getTotalAngle() { return totalAngle; }
        public void setTotalAngle(double totalAngle) { this.totalAngle = totalAngle; }

        public int getEdgeIndex() { return edgeIndex; }
        public void setEdgeIndex(int edgeIndex) { this.edgeIndex = edgeIndex; }

        public List<String> getDebugSteps() { return debugSteps; }
        public void addDebugStep(String step) { this.debugSteps.add(step); }

        public void printDebugInfo() {
            System.out.println("=== 电子围栏判断调试信息 ===");
            System.out.println("测试点: (" + testPoint.getLon() + ", " + testPoint.getLat() + ")");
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

        // getters
        public double getMinLng() { return minLng; }
        public double getMaxLng() { return maxLng; }
        public double getMinLat() { return minLat; }
        public double getMaxLat() { return maxLat; }
    }
}