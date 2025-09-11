package com.api.apigateway.risk;

/**
 * 模型打分接口（Isolation Forest / One-Class SVM）
 * 运行逻辑：输入特征向量，输出异常分数（0~1，越大越异常）。
 */
public interface ModelScorer {
    /** @param fv 特征向量
     *  @return 风险分（0~1） */
    double score(FeatureVector fv);
}