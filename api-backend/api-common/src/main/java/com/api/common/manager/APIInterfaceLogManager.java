package com.api.common.manager;

import com.api.common.constant.APIInterfaceMqConstant;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.stereotype.Component;

import javax.annotation.Resource;

/**
 * @author: 崔老爷
 * Date: 2024/10/16 11:13
 * @Description: 发送接口日志到队列
 */
@Component
public class APIInterfaceLogManager {
    @Resource
    private RabbitTemplate rabbitTemplate;
    public  void  sendMessage(String message){
        rabbitTemplate.convertAndSend(APIInterfaceMqConstant.API_INTERFACE_LOG_EXCHANGE,
                APIInterfaceMqConstant.API_INTERFACE_LOG_ROUTE_KEY,message);
    }

}
