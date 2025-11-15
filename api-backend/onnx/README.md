# ONNX 风控模型训练说明（IsolationForest，机器学习）

- 日期：2025-11-15
- 模块：api-backend/onnx

---

## 结论
- 此处训练的模型为**传统机器学习模型**，使用 scikit-learn 的 `IsolationForest`（无监督异常检测），而非深度学习模型。
- 训练完成后通过 `skl2onnx` 导出为 `iforest.onnx`，供网关使用 ONNX Runtime 在生产环境进行在线推理（风险评分）。

---

## 脚本与产物
- 训练脚本：`train_iforest.py`
- 验证脚本：`verify_iforest.py`
- 示例/演示：`main.py`
- 导出产物：`iforest.onnx`
- 依赖清单：`requirements.txt`

---

## 模型与依赖
- 模型：`sklearn.ensemble.IsolationForest`
- 预处理：`StandardScaler`
- 导出：`skl2onnx.convert_sklearn`
- 在线推理（在网关）：`onnxruntime`（Java 侧通过 ONNX Runtime 推理）

安装（推荐新建虚拟环境后）：
```bash
pip install -r requirements.txt
```

---

## 数据来源与特征工程
- 数据源：MySQL 表 `gateway_access_log`（最近30天）
- 连接配置在 `train_iforest.py` 顶部（如 `DB_HOST/DB_NAME` 等），请根据环境调整。
- 核心特征构建：
  - 基础特征：
    - `method_get`, `method_post`, `header_cnt`, `ua_len`, `query_size`, `body_size`, `param_cnt`, `is_ak_present`, `has_user`, `user_mod_10`, `path_hash_mod_100`, `ip_hash_mod_1000`, `ua_hash_mod_1000`
  - 时间窗口特征（分钟级）：
    - `qps_user_path`：按 (user_id, interface_info_id, minute) 聚合的 QPS
    - `delta_user_path`：相邻分钟 QPS 增量
    - `entropy_ip`：同一用户在窗口内 IP 分布熵（集中度越高，熵越低）

---

## 特征顺序（需与 Java 网关完全一致）
该顺序需与网关 `RiskConfig.modelScorer()` 中的 `ORDER` 一一对应：
```
method_get, method_post, header_cnt, ua_len, query_size, body_size, param_cnt, is_ak_present,
has_user, user_mod_10, path_hash_mod_100,
qps_user_path, delta_user_path, entropy_ip, ip_hash_mod_1000, ua_hash_mod_1000
```

---

## 训练与导出
- 训练管线：
  - `Pipeline([StandardScaler(), IsolationForest(n_estimators=150, contamination=0.05, random_state=42)])`
- 导出 ONNX：
  - `skl2onnx.convert_sklearn(..., target_opset={"": 13, "ai.onnx.ml": 3})`
  - 输出文件：`iforest.onnx`

运行：
```bash
# 进入目录
cd api-backend/onnx

# 训练并导出模型（需确保 MySQL 可连通且 gateway_access_log 存在数据）
python train_iforest.py

# 可选：快速验证 onnx 输出
python verify_iforest.py
```

---

## 网关在线推理集成（Java）
- 推理类：`api-backend/api-gateway/src/main/java/com/api/apigateway/risk/OnnxIsolationScorer.java`
- Bean 装配：`api-backend/api-gateway/src/main/java/com/api/apigateway/config/RiskConfig.java`
  - 默认加载：`classpath:models/iforest.onnx`
- 部署注意：
  - 将 `iforest.onnx` 拷贝到网关模块资源目录：`api-backend/api-gateway/src/main/resources/models/iforest.onnx`
  - 或者修改 `RiskConfig` 中的加载路径为绝对路径/可配置路径。
- 运行特性：
  - 经典机器学习模型，CPU 推理即可，无需 GPU。
  - 与规则引擎打分融合，用于网关风控（可输出 NearBlock 头、参与审计及风控决策）。

---

## 关键参数与调优
- `n_estimators`：基学习器数量（默认 150），越大越稳但推理/训练时间更长
- `contamination`：异常比例估计（默认 0.05），影响判定阈值
- `random_state`：随机种子（默认 42），可复现实验
- 建议：结合业务告警/拦截误杀率，配合规则阈值与综合分阈值（网关侧）联合调优。

---

## 常见问题（FAQ）
- Q: 运行 `train_iforest.py` 报 "gateway_access_log 没有数据"？
  - A: 先导入或生成一定量的访问日志数据；或将查询窗口与表名改为你的实际环境。
- Q: 网关加载模型失败？
  - A: 确认 `iforest.onnx` 已按路径放置；或调整 `RiskConfig` 中的模型加载路径；检查打包是否包含资源文件。
- Q: 推理速度如何？
  - A: IsolationForest + CPU 一般毫秒级，随特征维度与并发增加；可配合网关重试/熔断与缓存策略使用。

---

如需扩展到灰度/版本路由，可在网关侧引入 Weighted/Canary 路由与 Dubbo 版本/标签路由策略，与当前风控、限流、熔断机制协同。
