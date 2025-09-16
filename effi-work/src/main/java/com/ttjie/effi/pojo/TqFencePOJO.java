package com.ttjie.effi.pojo;

/**
 * 途强围栏Dto类
 * @author ttjie
 *{"page":1,"pageSize":100,"createTime":"2025-01-16 09:27:49","fenceId":"3b55632159424c60b0718350df444215",
 *"fenceName":"熙山府10号楼门前","shape":"polygon","fenceRadius":0,
 *"fenceJson":"[{\"lat\":39.924685237348655,\"lon\":116.17105626376807},{\"lat\":39.924692153962305,\"lon\":116.17138863680675}
 *,{\"lat\":39.92459877961866,\"lon\":116.171366179169},{\"lat\":39.92462644610422,\"lon\":116.17105626376807},
 *{\"lat\":39.924685237348655,\"lon\":116.17105626376807}]",
 *"userId":"3618609","imei":"","fenceSetup":"","fenceType":"","validFlag":"1"}
 */
public class TqFencePOJO {

    private String fenceId;
    private String fenceName;
    private String share;
    private String fenceJson;
    private String validFlag;
    private String createTime;
    public String getFenceId() {
        return fenceId;
    }
    public void setFenceId(String fenceId) {
        this.fenceId = fenceId;
    }
    public String getFenceName() {
        return fenceName;
    }
    public void setFenceName(String fenceName) {
        this.fenceName = fenceName;
    }
    public String getShare() {
        return share;
    }
    public void setShare(String share) {
        this.share = share;
    }
    public String getFenceJson() {
        return fenceJson;
    }
    public void setFenceJson(String fenceJson) {
        this.fenceJson = fenceJson;
    }
    public String getValidFlag() {
        return validFlag;
    }
    public void setValidFlag(String validFlag) {
        this.validFlag = validFlag;
    }
    public String getCreateTime() {
        return createTime;
    }
    public void setCreateTime(String createTime) {
        this.createTime = createTime;
    }
    @Override
    public String toString() {
        return "TqFencePOJO [fenceId=" + fenceId + ", fenceName=" + fenceName + ", share=" + share + ", fenceJson="
                + fenceJson + ", validFlag=" + validFlag + ", createTime=" + createTime + "]";
    }
}
