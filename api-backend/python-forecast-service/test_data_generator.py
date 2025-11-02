# test_data_generator.py
import json
from datetime import datetime, timedelta
import random
import math


def generate_test_data(days=7, hourly=True):
    """
    生成模拟的接口流量测试数据

    Args:
        days: 生成多少天的数据
        hourly: 是否按小时粒度

    Returns:
        测试数据列表
    """
    data = []
    start_time = datetime.now() - timedelta(days=days)

    for i in range(days * 24 if hourly else days):
        timestamp = start_time + timedelta(hours=i if hourly else i * 24)

        # 模拟真实流量模式：
        # 1. 基础流量
        base = 100

        # 2. 日周期（工作时间高峰）
        hour = timestamp.hour
        if 9 <= hour <= 11 or 14 <= hour <= 16:
            daily_pattern = 1.8  # 工作时间高峰
        elif 1 <= hour <= 6:
            daily_pattern = 0.3  # 凌晨低谷
        else:
            daily_pattern = 1.0

        # 3. 周周期（周末流量低）
        weekday = timestamp.weekday()
        if weekday >= 5:  # 周末
            weekly_pattern = 0.6
        else:
            weekly_pattern = 1.0

        # 4. 趋势（逐渐增长）
        trend = 1 + (i / (days * 24)) * 0.2

        # 5. 随机噪声
        noise = random.uniform(0.9, 1.1)

        # 综合计算
        request_count = int(base * daily_pattern * weekly_pattern * trend * noise)

        data.append({
            "timestamp": timestamp.strftime("%Y-%m-%d %H:%M:%S"),
            "request_count": max(10, request_count)  # 最小10个请求
        })

    return data


def save_test_data(filename="test_data.json"):
    """保存测试数据到文件"""
    data = generate_test_data(days=7, hourly=True)
    with open(filename, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2, ensure_ascii=False)
    print(f"测试数据已保存到 {filename}")
    print(f"数据点数: {len(data)}")
    return data


if __name__ == "__main__":
    save_test_data()