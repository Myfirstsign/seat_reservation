package com.example.entity;


/**
 * 座位预约
*/
public class Apply {
    /** 主键ID */
    private Integer id;
    /** 用户idId */
    private Integer userId;
    /** 自习室idId */
    private Integer roomId;
    /** 座位idId */
    private Integer seatId;
    /** 预约日期 */
    private String day;
    /** 开始时间 */
    private String startTime;
    /** 结束时间 */
    private String endTime;
    /** 申请原因 */
    private String reason;
    /** 创建时间 */
    private String createTime;
    /** 申请状态 */
    private String status;
    private String userName;
    private String roomName;
    private String seatSeatNumber;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public Integer getRoomId() {
        return roomId;
    }

    public void setRoomId(Integer roomId) {
        this.roomId = roomId;
    }

    public String getRoomName() {
        return roomName;
    }

    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }

    public Integer getSeatId() {
        return seatId;
    }

    public void setSeatId(Integer seatId) {
        this.seatId = seatId;
    }

    public String getSeatSeatNumber() {
        return seatSeatNumber;
    }

    public void setSeatSeatNumber(String seatSeatNumber) {
        this.seatSeatNumber = seatSeatNumber;
    }

    public String getDay() {
        return day;
    }

    public void setDay(String day) {
        this.day = day;
    }

    public String getStartTime() {
        return startTime;
    }

    public void setStartTime(String startTime) {
        this.startTime = startTime;
    }

    public String getEndTime() {
        return endTime;
    }

    public void setEndTime(String endTime) {
        this.endTime = endTime;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason;
    }

    public String getCreateTime() {
        return createTime;
    }

    public void setCreateTime(String createTime) {
        this.createTime = createTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

}