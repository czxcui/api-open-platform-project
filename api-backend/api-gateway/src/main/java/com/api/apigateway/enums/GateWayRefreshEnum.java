package com.api.apigateway.enums;

/**
 * @author: 崔老爷
 * Date: 2024/10/20 14:00
 * @Description:
 */
public enum GateWayRefreshEnum {
    /**
     * 消息Tag枚举
     */
    SUCCESS("success", "成功"),
    FAILURE("failure", "失败");

    GateWayRefreshEnum(String value, String desc) {
        this.value = value;
        this.desc = desc;
    }

    private final String value;
    private final String desc;

    public String getValue() {
        return value;
    }

    public String getDesc() {
        return desc;
    }

}
