package com.yupi.project.mq;

import com.api.common.common.ErrorCode;
import com.api.common.constant.APIInterfaceMqConstant;
import com.api.common.model.entity.InterfaceInfoLog;
import com.google.gson.Gson;
import com.rabbitmq.client.Channel;
import com.yupi.project.exception.BusinessException;
import com.yupi.project.service.InterfaceInfoLogService;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.amqp.support.AmqpHeaders;
import org.springframework.messaging.handler.annotation.Header;
import org.springframework.stereotype.Component;

import javax.annotation.Resource;
import java.io.IOException;

/**
 * @author: 崔老爷
 * Date: 2024/10/16 11:31
 * @Description:
 */

@Component
@Slf4j
public class APIMessageConsumer {


    @Resource
    private InterfaceInfoLogService interfaceInfoLogService;

    @RabbitListener(queues = {APIInterfaceMqConstant.API_INTERFACE_LOG_QUEUE}, ackMode = "MANUAL")
    public void receiveMessage(String message, Channel channel, @Header(AmqpHeaders.DELIVERY_TAG) long deliveryTag) throws IOException {
        log.info("-------------添加接口日志 APIMessageConsumer-------------");
        log.info("receiveMessage api_interface_log   exchange={} queue={} route_key={} delivery_tag={} message={}",
                APIInterfaceMqConstant.API_INTERFACE_LOG_EXCHANGE,
                APIInterfaceMqConstant.API_INTERFACE_LOG_QUEUE,
                APIInterfaceMqConstant.API_INTERFACE_LOG_ROUTE_KEY,
                deliveryTag,
                message
        );
        if (StringUtils.isBlank(message)) {
            //空的消息没有必要再放到队列中
            channel.basicNack(deliveryTag, false, false);
            throw new BusinessException(ErrorCode.OPERATION_ERROR, "消息为空");
        }
        try{
            Gson gson = new Gson();
            InterfaceInfoLog interfaceInfoLog = gson.fromJson(message, InterfaceInfoLog.class);
            if(interfaceInfoLog==null){
                channel.basicNack(deliveryTag, false, false);
                throw new BusinessException(ErrorCode.OPERATION_ERROR, "消息为空");
            }
            if(!interfaceInfoLogService.save(interfaceInfoLog)){
                channel.basicNack(deliveryTag, false, false);
                throw new BusinessException(ErrorCode.SYSTEM_ERROR, "保存失败");
            }
            channel.basicAck(deliveryTag,false);
        }catch (Exception e){
            channel.basicNack(deliveryTag, false, false);
            throw new BusinessException(ErrorCode.SYSTEM_ERROR);
        }

    }
}
