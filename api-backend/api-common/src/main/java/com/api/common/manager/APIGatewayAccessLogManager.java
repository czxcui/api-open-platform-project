package com.api.common.manager;


import com.api.common.constant.APIInterfaceMqConstant;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.stereotype.Component;

import javax.annotation.Resource;


/**
 * 发送接口日志到队列
 */
@Component
public class APIGatewayAccessLogManager {

    @Resource
    private RabbitTemplate rabbitTemplate;


    public void sendMessage(String message){

        rabbitTemplate.convertAndSend(APIInterfaceMqConstant.API_GATEWAY_ACCESS_LOG_EXCHANGE,
                APIInterfaceMqConstant.API_GATEWAY_ACCESS_LOG_ROUTE_KEY,message);

    }
}
