package com.api.apigateway.risk;

/**
 * 细分风险分组件
 * 运行逻辑：
 * - 规则引擎输出 ruleScore；
 * - 模型推理输出 modelScore；
 * - RiskService 融合为综合分 composite（0~1）。
 */
public class RiskScore {
    public double ruleScore;     // 规则风险分（0~1）
    public double modelScore;    // 模型风险分（0~1）
    public double composite;     // 融合风险分（0~1）
}