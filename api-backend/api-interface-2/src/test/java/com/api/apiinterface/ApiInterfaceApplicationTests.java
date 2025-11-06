package com.api.apiinterface;

import com.api.apiclientsdk.client.ApiClient;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

@SpringBootTest
class ApiInterfaceApplicationTests {


    @Resource
    private ApiClient apiClient;
    @Test
    void contextLoads() {

//            apiClient.getNameByGet("123");
    }

}
