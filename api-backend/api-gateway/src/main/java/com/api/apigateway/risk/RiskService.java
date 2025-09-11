package com.api.apigateway.risk;

import java.util.HashMap;
import java.util.Map;

/**
 * 风控服务
 * 运行逻辑：
 * 1) 提取特征（FeatureExtractor）
 * 2) 规则引擎打分（RulesEngine）
 * 3) 模型打分（ModelScorer）
 * 4) 融合为综合分（composite = w_rule*rule + w_model*model）
 * 5) 根据阈值返回：放行 / 加严 / 拦截
 */
public class RiskService {

    private final FeatureExtractor extractor;
    private final RulesEngine rules;
    private final ModelScorer model;

    // 权重与阈值（可配置）
    private double wRule = 0.5;        // 规则分权重
    private double wModel = 0.5;       // 模型分权重
    private double tightenThreshold = 0.6; // 加严阈值（≥则验证码/灰度）
    private double blockThreshold   = 0.85; // 拦截阈值（≥则直接拒绝）

    public RiskService(FeatureExtractor extractor, RulesEngine rules, ModelScorer model){
        this.extractor = extractor;
        this.rules = rules;
        this.model = model;
    }

    /** 计算决策（主入口） */
    public RiskDecision decide(RiskContext ctx){
        FeatureVector fv = extractor.extract(ctx);

        Map<String,String> tags = new HashMap<String,String>();
        double rScore = rules.eval(ctx, fv, tags);
        double mScore = model.score(fv);

        RiskScore rs = new RiskScore();
        rs.ruleScore = rScore;
        rs.modelScore = mScore;
        rs.composite = clamp(wRule*rScore + wModel*mScore);

        String reason = composeReason(tags, rs);

        if (rs.composite >= blockThreshold){
            return RiskDecision.block(reason, rs.composite, rScore, mScore);
        }else if (rs.composite >= tightenThreshold){
            return RiskDecision.tighten(reason, rs.composite, rScore, mScore);
        }else{
            return RiskDecision.pass(reason, rs.composite, rScore, mScore);
        }
    }

    private static String composeReason(Map<String,String> tags, RiskScore rs){
        return "rule=" + round(rs.ruleScore) + ",model=" + round(rs.modelScore) + ",tags=" + tags.keySet();
    }

    private static double clamp(double v){ return Math.max(0.0, Math.min(1.0, v)); }
    private static String round(double d){ return String.format(java.util.Locale.US, "%.3f", d); }
}