package com.api.common.common;

import lombok.Data;

import java.io.Serializable;

/**
 * 删除请求
 *
 * @author cui
 */
@Data
public class DeleteRequest implements Serializable {
    /**
     * id
     */
    private Long id;

    private static final long serialVersionUID = 1L;
}