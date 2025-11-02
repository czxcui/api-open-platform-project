package com.api.apiclientsdk.model;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class InterfaceInfoInvokeParams implements Serializable {
    private static final long serialVersionUID = 1L;

    private String url;

    private String method;

    private String params;

    private String accessKey;

    private String secretKey;
}
