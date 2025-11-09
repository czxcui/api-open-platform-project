import React, {useEffect, useState} from "react";
import {listTopInvokeInterfaceUsingGet} from "@/services/api-backend/analysisController";
import {message} from "antd";
import ReactECharts from "echarts-for-react";


export const TopInvoke: React.FC =()=>{
  const [data, setData] = useState<API.InterfaceInfoVO[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  useEffect(() => {
    try {
      setLoading(true)
      listTopInvokeInterfaceUsingGet().then(res=>{
        if(res.data){
          setTimeout(()=> setData(res.data),2300)
        }
      })
    } catch (error) {
      message.error('修改失败');
    }finally {
      setTimeout(()=> setLoading(false),3000)
    }
  },[])
  const chartData=data.map(item=>{
    return {
      value:item.totalNum,
      name:item.name
    }
  })
  const option = {
    title: {
      text: 'Top3调用次数最多的接口',
      left: 'center'
    },
    tooltip: {
      trigger: 'item'
    },
    legend: {
      orient: 'vertical',
      left: 'left'
    },
    series: [
      {
        name: 'Access From',
        type: 'pie',
        radius: '50%',
        data:chartData,
        emphasis: {
          itemStyle: {
            shadowBlur: 10,
            shadowOffsetX: 0,
            shadowColor: 'rgba(0, 0, 0, 0.5)'
          }
        }
      }
    ]
  };
  return <ReactECharts    showLoading={loading} option={option}/>
}
