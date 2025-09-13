package com.example.entity;


/**
 * 自习室信息
*/
public class Room {
    /** 主键ID */
    private Integer id;
    /** 自习室名称 */
    private String name;
    /** 自习室图片 */
    private String img;
    /** 自习室地址 */
    private String address;
    /** 负责人名称 */
    private String principalName;
    /** 负责人电话 */
    private String principalPhone;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getImg() {
        return img;
    }

    public void setImg(String img) {
        this.img = img;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getPrincipalName() {
        return principalName;
    }

    public void setPrincipalName(String principalName) {
        this.principalName = principalName;
    }

    public String getPrincipalPhone() {
        return principalPhone;
    }

    public void setPrincipalPhone(String principalPhone) {
        this.principalPhone = principalPhone;
    }

}