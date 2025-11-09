import {
  PageContainer,
} from '@ant-design/pro-components';
import '@umijs/max';
import React, {useEffect, useState} from 'react';

import {Card, Col, message, Row} from "antd";
import {TopInvoke} from "@/components/analysis/topInvoke";
import {TrafficForecastChart} from "@/components/analysis/trafficForecastChart";
import {RealtimeTraffic} from "@/components/analysis/realtimeTraffic";
import {TrafficSummary} from "@/components/analysis/trafficSummary";
import {getInterfaceNamesUsingGet} from "@/services/api-backend/interfaceInfoController";
import {storage} from "@/utils/storage";
import {LocalStorageKeys} from "@/contants/LocalStorageKeys";
import {TTL} from "@/contants/CommonContatns";


const InterfaceInfoAnalysis: React.FC = () => {
  const [data,setData]=useState<{id: number, name: string}[]>([])


  const loadData=async ()=>{
    try {
      const key=LocalStorageKeys.INTERFACE_NAMES

      const storageData=storage.get<{id: number, name: string}[]>(key)
      if(storageData){
        setData(storageData)
        return
      }
      const {data:response} =await getInterfaceNamesUsingGet()
      if(response&&response?.length>0){
        const items=response.map(i=>(
          {
            id: i.id!,
            name: i.name!
          }
        ))
        setData(items)
        storage.set(key,items,TTL.ONE_DAY)
      }
    }catch (e){
      message.error("接口信息获取失败，",e)
    }
  }
  useEffect(() => {
    loadData()
  }, []);

  return (
    <PageContainer>
      <Row gutter={[16, 16]} justify="space-between">
        <Col  span={24}>
          <Card bordered={false}>
            <TopInvoke/>
          </Card>
        </Col>
        <Col  span={24}>
          <Card title={"接口流量预测"} bordered={false}>
            <TrafficForecastChart infoVo={data}/>
          </Card>
        </Col>
        <Col  span={24}>
          <Card title={"实时流量监控数据（最近1小时）"} bordered={false}>
            <RealtimeTraffic infoVo={data}/>
          </Card>
        </Col>
        <Col  span={24}>
          <Card title={"指定接口流量统计摘要"} bordered={false}>
            <TrafficSummary infoVo={data}/>
          </Card>
        </Col>
      </Row>
    </PageContainer>
  );
};
export default InterfaceInfoAnalysis;
