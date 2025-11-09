-- ============================================
-- 更新 gateway_access_log 表的 created_at 字段
-- 将时间随机分布在当前时间到未来30分钟内
-- ============================================

-- 说明：
-- 此脚本会将 gateway_access_log 表中所有记录的 created_at 字段
-- 更新为从当前时间到未来30分钟之间的随机时间

-- 执行前建议先备份数据
-- CREATE TABLE gateway_access_log_backup AS SELECT * FROM gateway_access_log;

-- 更新所有记录的 created_at 字段
-- 使用 TIMESTAMPADD 和 RAND() 函数生成随机时间
-- 30分钟 = 30 * 60 = 1800 秒
UPDATE `gateway_access_log`
SET `created_at` = TIMESTAMPADD(
    SECOND,
    FLOOR(RAND() * 1800),  -- 0 到 1800 秒之间的随机数（30分钟）
    NOW()  -- 当前时间作为起始点
);

-- 验证更新结果（可选）
-- 查看时间范围
-- SELECT 
--     MIN(created_at) AS min_time,
--     MAX(created_at) AS max_time,
--     COUNT(*) AS total_records,
--     TIMESTAMPDIFF(SECOND, MIN(created_at), MAX(created_at)) AS time_span_seconds
-- FROM gateway_access_log;

-- 查看时间分布（按分钟统计）
-- SELECT 
--     DATE_FORMAT(created_at, '%Y-%m-%d %H:%i') AS minute,
--     COUNT(*) AS count
-- FROM gateway_access_log
-- GROUP BY DATE_FORMAT(created_at, '%Y-%m-%d %H:%i')
-- ORDER BY minute DESC;

