package com.api.common.service;

import com.api.common.model.entity.InterfaceInfo;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;


/**
* @author 86176
* @description 针对表【interface_info(接口信息)】的数据库操作Service
* @createDate 2024-09-26 11:22:31
*/
public interface InnerInterfaceInfoService  {


    /**
     * 从数据库中查询模拟接口是否存在（请求路径、请求方法、请求参数，返回接口信息，为空表示不存在）
     * @param path
     * @param method
     * @return
     */
    InterfaceInfo getInterfaceInfo(String path,String method);
    InterfaceInfo getInterfaceInfoById(String id);
    List<InterfaceInfo> listInterfaceInfos();



}
