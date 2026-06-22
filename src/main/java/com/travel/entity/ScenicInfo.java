package com.travel.entity;

import java.math.BigDecimal;
import java.util.Date;

public class ScenicInfo {
    private Integer scenicId;
    private String scenicName;
    private Integer typeId;
    private String typeName;
    private String address;
    private String openingHours;
    private BigDecimal ticketPrice;
    private String scenicDesc;
    private String scenicImg;
    private String audioUrl;
    private String navUrl;
    private String recommendRouteDesc;
    private String recommendStartPoint;
    private String recommendEndPoint;
    private Integer clickCount;
    private Integer status;
    private Date createTime;
    private Date updateTime;
    private Boolean isCollected;

    public Integer getScenicId() {
        return scenicId;
    }

    public void setScenicId(Integer scenicId) {
        this.scenicId = scenicId;
    }

    public String getScenicName() {
        return scenicName;
    }

    public void setScenicName(String scenicName) {
        this.scenicName = scenicName;
    }

    public Integer getTypeId() {
        return typeId;
    }

    public void setTypeId(Integer typeId) {
        this.typeId = typeId;
    }

    public String getTypeName() {
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getOpeningHours() {
        return openingHours;
    }

    public void setOpeningHours(String openingHours) {
        this.openingHours = openingHours;
    }

    public BigDecimal getTicketPrice() {
        return ticketPrice;
    }

    public void setTicketPrice(BigDecimal ticketPrice) {
        this.ticketPrice = ticketPrice;
    }

    public String getScenicDesc() {
        return scenicDesc;
    }

    public void setScenicDesc(String scenicDesc) {
        this.scenicDesc = scenicDesc;
    }

    public String getScenicImg() {
        return scenicImg;
    }

    public void setScenicImg(String scenicImg) {
        this.scenicImg = scenicImg;
    }

    public String getAudioUrl() {
        return audioUrl;
    }

    public void setAudioUrl(String audioUrl) {
        this.audioUrl = audioUrl;
    }

    public String getNavUrl() {
        return navUrl;
    }

    public void setNavUrl(String navUrl) {
        this.navUrl = navUrl;
    }

    public String getRecommendRouteDesc() {
        return recommendRouteDesc;
    }

    public void setRecommendRouteDesc(String recommendRouteDesc) {
        this.recommendRouteDesc = recommendRouteDesc;
    }

    public String getRecommendStartPoint() {
        return recommendStartPoint;
    }

    public void setRecommendStartPoint(String recommendStartPoint) {
        this.recommendStartPoint = recommendStartPoint;
    }

    public String getRecommendEndPoint() {
        return recommendEndPoint;
    }

    public void setRecommendEndPoint(String recommendEndPoint) {
        this.recommendEndPoint = recommendEndPoint;
    }

    public Integer getClickCount() {
        return clickCount;
    }

    public void setClickCount(Integer clickCount) {
        this.clickCount = clickCount;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    public Boolean getIsCollected() {
        return isCollected;
    }

    public void setIsCollected(Boolean isCollected) {
        this.isCollected = isCollected;
    }
}
