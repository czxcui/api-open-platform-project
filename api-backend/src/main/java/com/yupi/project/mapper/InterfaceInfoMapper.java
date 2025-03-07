package com.yupi.project.mapper;

import com.api.common.model.entity.InterfaceInfo;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.yupi.project.model.vo.InterfaceInfoRandVO;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;


/**
 * @author 86176
 * @description 针对表【interface_info(接口信息)】的数据库操作Mapper
 * @createDate 2024-09-26 11:22:31
 * @Entity generator.domain.InterfaceInfo
 */
public interface InterfaceInfoMapper extends BaseMapper<InterfaceInfo> {


    //    @Select("select \n" +
//            "interface_info.id,interface_info.name,interface_info.description,interface_info.url,interface_info.`host`,\n" +
//            "interface_info.`status`,interface_info.method,interface_info.userId,user.userName\n" +
//            "from interface_info \n" +
//            "JOIN user on user.id=interface_info.userId \n" +
//            "ORDER BY RAND() limit #{size}")
    @Select(
            "<script> \n" +
                    "select \n" +
                    "interface_info.id,interface_info.name,interface_info.description,interface_info.url,interface_info.`host`,\n" +
                    "interface_info.`status`,interface_info.method,interface_info.userId,user.userName\n" +
                    "from interface_info \n" +
                    "JOIN user on user.id=interface_info.userId \n" +
                    "where interface_info.id in \n" +
                    "<foreach item='item' collection='ids' open='(' separator=',' close=')'> \n" +
                    "#{item}" +
                    "</foreach> \n" +
                    "</script>"
    )
    List<InterfaceInfoRandVO> rand(@Param("ids") List<Long> ids);

}




