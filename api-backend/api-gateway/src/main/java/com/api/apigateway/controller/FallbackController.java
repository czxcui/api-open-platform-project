package com.api.apigateway.controller;

import com.api.common.common.BaseResponse;
import com.api.common.common.ErrorCode;
import com.api.common.common.ResultUtils;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * @author: 崔老爷
 * Date: 2024/10/13 20:42
 * @Description:
 */
@RestController()
@RequestMapping("/error")
@Slf4j
public class FallbackController {

    @GetMapping("/fallback")
    public BaseResponse<String> fallback() {
        log.error("接口异常，请稍后再使用此接口！ get");
        return ResultUtils.error(ErrorCode.INVOKE_INTERFACE_ERROR,"接口异常，请稍后在使用此接口！");
    }

    @PostMapping("/fallback")
    public BaseResponse<String> fallbackPost() {
        log.error("接口异常，请稍后再使用此接口！ post");
        return ResultUtils.error(ErrorCode.INVOKE_INTERFACE_ERROR, "接口异常，请稍后再使用此接口！");
    }
}
