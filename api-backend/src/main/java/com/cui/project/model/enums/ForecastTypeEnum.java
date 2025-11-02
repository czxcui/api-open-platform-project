package com.cui.project.model.enums;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 帖子性别枚举
 *
 * @author yupi
 */
public enum ForecastTypeEnum {

    PROPHET("prophet"),
    LSTM("lstm" ),
    ARIMA("arima" ),
    ENSEMBLE("ensemble" );

    private final String text;

    ForecastTypeEnum(String text) {
        this.text = text;

    }




    public String getText() {
        return text;
    }
}
