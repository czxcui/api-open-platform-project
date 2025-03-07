package com.yupi.project.es;

import com.yupi.project.model.dto.interfaceInfo.InterfaceInfoEsDTO;

import org.springframework.data.elasticsearch.repository.ElasticsearchRepository;
import org.springframework.stereotype.Repository;

/**
 * @author: 崔老爷
 * Date: 2024/10/23 8:47
 * @Description:
 */
public interface InterfaceInfoEsRepository extends ElasticsearchRepository<InterfaceInfoEsDTO, Long> {

}
