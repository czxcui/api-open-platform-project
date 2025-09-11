package com.yupi.project.init;

import com.api.common.constant.APIInterfaceMqConstant;
import com.rabbitmq.client.Channel;
import com.rabbitmq.client.Connection;
import com.rabbitmq.client.ConnectionFactory;

import java.io.IOException;
import java.util.concurrent.TimeoutException;

/**
 * @author: 崔老爷
 * Date: 2024/10/16 10:54
 * @Description: 初始化接口日志交换机和队列
 */
public class InitMqMain {
    public static void main(String[] args) {
        try {
            ConnectionFactory factory = new ConnectionFactory();
            factory.setHost("192.168.140.128");
            factory.setPort(5672);
            factory.setUsername("rabbit");
            factory.setPassword("123456");
            factory.setVirtualHost("/");
            Connection connection = factory.newConnection();
            Channel channel = connection.createChannel();
            channel.exchangeDeclare(APIInterfaceMqConstant.API_INTERFACE_LOG_EXCHANGE, "direct");
            channel.queueDeclare(APIInterfaceMqConstant.API_INTERFACE_LOG_QUEUE, true, false, false, null);
            channel.queueBind(APIInterfaceMqConstant.API_INTERFACE_LOG_QUEUE, APIInterfaceMqConstant.API_INTERFACE_LOG_EXCHANGE, APIInterfaceMqConstant.API_INTERFACE_LOG_ROUTE_KEY);

            Channel channel1 = connection.createChannel();
            channel1.exchangeDeclare(APIInterfaceMqConstant.API_DYNAMIC_ROUTE_EXCHANGE, "direct");
            channel1.queueDeclare(APIInterfaceMqConstant.API_DYNAMIC_ROUTE_QUEUE, true, false, false, null);
            channel1.queueBind(APIInterfaceMqConstant.API_DYNAMIC_ROUTE_QUEUE,
                    APIInterfaceMqConstant.API_DYNAMIC_ROUTE_EXCHANGE,
                    APIInterfaceMqConstant.API_DYNAMIC_ROUTE_ROUTE_KEY);

            Channel channel2 = connection.createChannel();
            channel2.queueDeclare(APIInterfaceMqConstant.API_DYNAMIC_REFRESH_ROUTE_QUEUE, true, false, false, null);
            channel2.queueBind(APIInterfaceMqConstant.API_DYNAMIC_REFRESH_ROUTE_QUEUE,
                    APIInterfaceMqConstant.API_DYNAMIC_ROUTE_EXCHANGE,
                    APIInterfaceMqConstant.API_DYNAMIC_REFRESH_ROUTE_ROUTE_KEY);


            Channel channel3 = connection.createChannel();
            channel1.exchangeDeclare(APIInterfaceMqConstant.API_GATEWAY_ACCESS_LOG_EXCHANGE, "direct");
            channel3.queueDeclare(APIInterfaceMqConstant.API_GATEWAY_ACCESS_LOG_QUEUE, true, false, false, null);
            channel3.queueBind(APIInterfaceMqConstant.API_GATEWAY_ACCESS_LOG_QUEUE,
                    APIInterfaceMqConstant.API_GATEWAY_ACCESS_LOG_EXCHANGE,
                    APIInterfaceMqConstant.API_GATEWAY_ACCESS_LOG_ROUTE_KEY);

            channel3.close();
            channel2.close();
            channel1.close();
            channel.close();
            connection.close();
        } catch (IOException e) {
            throw new RuntimeException(e);
        } catch (TimeoutException e) {
            throw new RuntimeException(e);
        }


    }
}
