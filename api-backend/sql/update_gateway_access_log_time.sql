-- ============================================
-- 更新 gateway_access_log 表的 created_at 字段
-- 将时间随机分布在前7天到当前时间之间
-- ============================================

-- 说明：
-- 此脚本会将 gateway_access_log 表中所有记录的 created_at 字段
-- 更新为从当前时间往前推7天到当前时间之间的随机时间

-- 执行前建议先备份数据
-- CREATE TABLE gateway_access_log_backup AS SELECT * FROM gateway_access_log;

-- 更新所有记录的 created_at 字段
-- 使用 TIMESTAMPADD 和 RAND() 函数生成随机时间
-- 7天 = 7 * 24 * 60 * 60 = 604800 秒
UPDATE `gateway_access_log`
SET `created_at` = TIMESTAMPADD(
    SECOND,
    FLOOR(RAND() * 604800),  -- 0 到 604800 秒之间的随机数（7天）
    DATE_SUB(NOW(), INTERVAL 7 DAY)  -- 7天前的时间作为起始点
);

-- 验证更新结果（可选）
-- 查看时间范围
-- SELECT 
--     MIN(created_at) AS min_time,
--     MAX(created_at) AS max_time,
--     COUNT(*) AS total_records
-- FROM gateway_access_log;

-- 查看时间分布（按天统计）
-- SELECT 
--     DATE(created_at) AS date,
--     COUNT(*) AS count
-- FROM gateway_access_log
-- GROUP BY DATE(created_at)
-- ORDER BY date DESC;

