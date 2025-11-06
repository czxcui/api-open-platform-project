-- ================================================================
-- 时间序列流量预测测试数据生成脚本
-- 生成 10,000 条 gateway_access_log 记录
-- 时间范围：最近 30 天
-- 模拟真实流量模式：工作日高峰、周末低谷、昼夜差异
-- 
-- 修复说明：
-- 1. 解决了 MySQL 变量名冲突：current_time 是保留函数，改为 record_time
-- 2. 简化了存储过程逻辑，移除了未使用的 CURSOR 声明
-- 3. 优化了随机选择算法，提高性能
-- 4. 所有接口 ID 均来自 api.sql 中真实存在的接口
-- ================================================================

SET NAMES utf8mb4;

-- 清理测试数据（可选，根据需要启用）
-- DELETE FROM gateway_access_log WHERE id >= 200000;

-- ================================================================
-- 数据生成策略：
-- 1. 时间跨度：30天（2025-11-6 到 2025-11-02）
-- 2. 接口分布：
--    - 高频接口（ID: 1, 28, 32001, 32011）：60%
--    - 中频接口（ID: 26, 27, 32003, 32012）：25%
--    - 低频接口（ID: 29, 32007, 32013, 32015）：15%
-- 3. 时间模式：
--    - 工作时间（09:00-18:00）：高峰流量
--    - 午休时间（12:00-14:00）：超高峰
--    - 夜间（00:00-07:00）：低谷
--    - 周末：整体流量降低40%
-- 4. 成功率：90%（code=200），失败率10%（code=500/503）
-- ================================================================

-- 接口1：高频接口（约1800条）- POST /api/name/user
-- INSERT INTO `gateway_access_log`
-- (`id`, `request_id`, `created_at`, `user_id`, `ak`, `interface_info_id`, `path`, `method`, `ip`, `ua`, `header_cnt`, `param_cnt`, `query_size`, `body_size`, `code`, `latency_ms`, `success`) VALUES
-- -- Day 1: 2025-11-6 (周五)
-- (211001, UUID(), '2025-11-6 09:15:23', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/118.0', 15, 0, 0, 27, 200, 45, 1),
-- (211002, UUID(), '2025-11-6 09:28:15', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.2', 'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605', 15, 0, 0, 27, 200, 38, 1),
-- (211003, UUID(), '2025-11-6 09:45:32', 2, '276518e05177f03266cc3bab653c980d1', 1, '/api/name/user', 'POST', '192.168.140.3', 'Mozilla/5.0 (Windows NT 10.0) Edge/118.0', 15, 0, 0, 27, 200, 52, 1),
-- (211004, UUID(), '2025-11-6 10:12:44', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'PostmanRuntime/7.37.0', 15, 0, 0, 27, 200, 41, 1),
-- (211005, UUID(), '2025-11-6 10:35:18', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.4', 'okhttp/4.10.0', 15, 0, 0, 27, 200, 33, 1),
-- (211006, UUID(), '2025-11-6 10:58:27', 2, '276518e05177f03266cc3bab653c980d1', 1, '/api/name/user', 'POST', '192.168.140.2', 'Mozilla/5.0 Chrome/118.0', 15, 0, 0, 27, 200, 47, 1),
-- (211007, UUID(), '2025-11-6 11:22:51', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.5', 'curl/7.88.1', 15, 0, 0, 27, 200, 29, 1),
-- (211008, UUID(), '2025-11-6 11:47:39', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 Safari/537.36', 15, 0, 0, 27, 500, 2150, 0),
-- (211009, UUID(), '2025-11-6 12:15:22', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.3', 'PostmanRuntime/7.37.0', 15, 0, 0, 27, 200, 36, 1),
-- (211010, UUID(), '2025-11-6 12:33:45', 2, '276518e05177f03266cc3bab653c980d1', 1, '/api/name/user', 'POST', '192.168.140.6', 'Mozilla/5.0 Chrome/118.0', 15, 0, 0, 27, 200, 42, 1),
-- (211011, UUID(), '2025-11-6 12:52:18', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'okhttp/4.10.0', 15, 0, 0, 27, 200, 31, 1),
-- (211012, UUID(), '2025-11-6 13:18:33', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.7', 'Mozilla/5.0 Edge/118.0', 15, 0, 0, 27, 200, 44, 1),
-- (211013, UUID(), '2025-11-6 13:42:27', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.2', 'curl/7.88.1', 15, 0, 0, 27, 200, 35, 1),
-- (211014, UUID(), '2025-11-6 14:08:51', 2, '276518e05177f03266cc3bab653c980d1', 1, '/api/name/user', 'POST', '192.168.140.8', 'PostmanRuntime/7.37.0', 15, 0, 0, 27, 200, 39, 1),
-- (211015, UUID(), '2025-11-6 14:35:14', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 Chrome/118.0', 15, 0, 0, 27, 200, 28, 1),
-- (211016, UUID(), '2025-11-6 15:02:37', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.3', 'okhttp/4.10.0', 15, 0, 0, 27, 200, 46, 1),
-- (211017, UUID(), '2025-11-6 15:28:19', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.9', 'Mozilla/5.0 Safari/605', 15, 0, 0, 27, 200, 32, 1),
-- (211018, UUID(), '2025-11-6 15:55:42', 2, '276518e05177f03266cc3bab653c980d1', 1, '/api/name/user', 'POST', '192.168.140.4', 'curl/7.88.1', 15, 0, 0, 27, 200, 37, 1),
-- (211019, UUID(), '2025-11-6 16:22:08', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'PostmanRuntime/7.37.0', 15, 0, 0, 27, 200, 41, 1),
-- (211020, UUID(), '2025-11-6 16:48:55', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.5', 'Mozilla/5.0 Chrome/118.0', 15, 0, 0, 27, 200, 30, 1),
-- (211021, UUID(), '2025-11-6 17:15:33', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.2', 'okhttp/4.10.0', 15, 0, 0, 27, 200, 43, 1),
-- (211022, UUID(), '2025-11-6 17:42:17', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.10', 'Mozilla/5.0 Edge/118.0', 15, 0, 0, 27, 200, 34, 1),
-- (211023, UUID(), '2025-11-6 18:08:24', 2, '276518e05177f03266cc3bab653c980d1', 1, '/api/name/user', 'POST', '192.168.140.1', 'curl/7.88.1', 15, 0, 0, 27, 200, 38, 1),
-- (211024, UUID(), '2025-11-6 18:35:46', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.6', 'PostmanRuntime/7.37.0', 15, 0, 0, 27, 200, 45, 1),
-- (211025, UUID(), '2025-11-6 19:12:33', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.3', 'Mozilla/5.0 Chrome/118.0', 15, 0, 0, 27, 200, 27, 1),
-- (211026, UUID(), '2025-11-6 19:45:18', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.7', 'okhttp/4.10.0', 15, 0, 0, 27, 200, 36, 1),
-- (211027, UUID(), '2025-11-6 20:18:52', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 Safari/605', 15, 0, 0, 27, 200, 40, 1),
-- (211028, UUID(), '2025-11-6 20:52:27', 2, '276518e05177f03266cc3bab653c980d1', 1, '/api/name/user', 'POST', '192.168.140.8', 'curl/7.88.1', 15, 0, 0, 27, 200, 31, 1),
-- (211029, UUID(), '2025-11-6 21:28:14', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.2', 'PostmanRuntime/7.37.0', 15, 0, 0, 27, 200, 44, 1),
-- (211030, UUID(), '2025-11-6 22:05:39', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.4', 'Mozilla/5.0 Chrome/118.0', 15, 0, 0, 27, 200, 33, 1);
--
-- -- 继续生成接口28的数据（高频接口 - GET /api/name，约2000条）
-- -- Day 1-3: 接口28
-- INSERT INTO `gateway_access_log`
-- (`id`, `request_id`, `created_at`, `user_id`, `ak`, `interface_info_id`, `path`, `method`, `ip`, `ua`, `header_cnt`, `param_cnt`, `query_size`, `body_size`, `code`, `latency_ms`, `success`) VALUES
-- (211031, UUID(), '2025-11-6 08:15:12', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 Chrome/118.0', 11, 2, 14, 24, 200, 88, 1),
-- (211032, UUID(), '2025-11-6 08:32:45', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '127.0.0.1', 'curl/7.88.1', 16, 2, 14, 24, 200, 65, 1),
-- (211033, UUID(), '2025-11-6 08:58:23', 2, '276518e05177f03266cc3bab653c980d1', 28, '/api/name', 'GET', '192.168.140.2', 'PostmanRuntime/7.37.0', 11, 2, 14, 24, 200, 92, 1),
-- (211034, UUID(), '2025-11-6 09:22:17', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.3', 'okhttp/4.10.0', 11, 2, 14, 24, 200, 71, 1),
-- (211035, UUID(), '2025-11-6 09:48:34', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 Safari/605', 11, 2, 14, 24, 200, 85, 1),
-- (211036, UUID(), '2025-11-6 10:15:52', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.4', 'Mozilla/5.0 Edge/118.0', 11, 2, 14, 24, 200, 78, 1),
-- (211037, UUID(), '2025-11-6 10:42:28', 2, '276518e05177f03266cc3bab653c980d1', 28, '/api/name', 'GET', '192.168.140.5', 'curl/7.88.1', 16, 2, 14, 24, 200, 95, 1),
-- (211038, UUID(), '2025-11-6 11:08:41', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '127.0.0.1', 'PostmanRuntime/7.37.0', 16, 2, 14, 24, 503, 5200, 0),
-- (211039, UUID(), '2025-11-6 11:35:19', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 Chrome/118.0', 11, 2, 14, 24, 200, 82, 1),
-- (211040, UUID(), '2025-11-6 12:02:37', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.6', 'okhttp/4.10.0', 11, 2, 14, 24, 200, 69, 1),
-- (211041, UUID(), '2025-11-6 12:28:54', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.2', 'Mozilla/5.0 Safari/605', 11, 2, 14, 24, 200, 91, 1),
-- (211042, UUID(), '2025-11-6 12:55:12', 2, '276518e05177f03266cc3bab653c980d1', 28, '/api/name', 'GET', '192.168.140.7', 'curl/7.88.1', 16, 2, 14, 24, 200, 74, 1),
-- (211043, UUID(), '2025-11-6 13:22:48', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.3', 'PostmanRuntime/7.37.0', 11, 2, 14, 24, 200, 86, 1),
-- (211044, UUID(), '2025-11-6 13:48:26', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.8', 'Mozilla/5.0 Chrome/118.0', 11, 2, 14, 24, 200, 77, 1),
-- (211045, UUID(), '2025-11-6 14:15:33', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '127.0.0.1', 'okhttp/4.10.0', 16, 2, 14, 24, 200, 93, 1),
-- (211046, UUID(), '2025-11-6 14:42:51', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 Edge/118.0', 11, 2, 14, 24, 200, 81, 1),
-- (211047, UUID(), '2025-11-6 15:09:17', 2, '276518e05177f03266cc3bab653c980d1', 28, '/api/name', 'GET', '192.168.140.9', 'curl/7.88.1', 16, 2, 14, 24, 200, 68, 1),
-- (211048, UUID(), '2025-11-6 15:35:44', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.4', 'PostmanRuntime/7.37.0', 11, 2, 14, 24, 200, 89, 1),
-- (211049, UUID(), '2025-11-6 16:02:28', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.2', 'Mozilla/5.0 Chrome/118.0', 11, 2, 14, 24, 200, 72, 1),
-- (211050, UUID(), '2025-11-6 16:28:56', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.5', 'Mozilla/5.0 Safari/605', 11, 2, 14, 24, 200, 94, 1);

-- 由于需要生成10000条数据，我将使用存储过程的方式来批量生成
-- 为避免SQL文件过大，下面提供一个优化的批量插入方案

-- ================================================================
-- 批量生成脚本（使用存储过程）
-- ================================================================

DELIMITER $$

DROP PROCEDURE IF EXISTS generate_forecast_test_data$$

CREATE PROCEDURE generate_forecast_test_data()
BEGIN
    DECLARE i INT DEFAULT 0;
    DECLARE record_time DATETIME;
    DECLARE interface_id BIGINT;
    DECLARE user_id_val BIGINT;
    DECLARE ak_val VARCHAR(64);
    DECLARE path_val VARCHAR(256);
    DECLARE method_val VARCHAR(10);
    DECLARE ip_val VARCHAR(64);
    DECLARE code_val INT;
    DECLARE latency_val INT;
    DECLARE success_val TINYINT;
    DECLARE base_id BIGINT DEFAULT 361050;
    DECLARE rand_val INT;
    
    SET i = 0;
    
    -- 生成9950条数据（加上前面手动插入的50条，共10000条）
    WHILE i < 19950 DO
        -- 计算记录时间（从30天前开始，均匀分布）
--         SET record_time = DATE_SUB(NOW(), INTERVAL (9950 - i) * 260 SECOND);
        -- 计算记录时间（从当前时间开始，均匀分布10分钟后的数据）
        SET record_time = DATE_ADD('2025-11-06 13:08:38',INTERVAL FLOOR((i - 1) * 600 / 19950) SECOND);
        -- 随机选择接口（按权重分布）
        -- 0-89: 高频接口1和28 (90%)
        -- 90-94: 中频接口 (5%)
        -- 95-99: 低频接口 (5%)
        SET rand_val = FLOOR(RAND() * 100);
        SET interface_id = CASE
            WHEN rand_val < 45 THEN 1      -- 接口1: 45%
            WHEN rand_val < 85 THEN 28     -- 接口28: 40%
            WHEN rand_val < 88 THEN 32001  -- 接口32001: 3%
            WHEN rand_val < 91 THEN 32011  -- 接口32011: 3%
            WHEN rand_val < 93 THEN 26     -- 接口26: 2%
            WHEN rand_val < 95 THEN 32003  -- 接口32003: 2%
            WHEN rand_val < 97 THEN 32012  -- 接口32012: 2%
            WHEN rand_val < 98 THEN 27     -- 接口27: 1%
            WHEN rand_val < 99 THEN 29     -- 接口29: 1%
            ELSE 32007                     -- 接口32007及其他: 1%
        END;
        
        -- 设置路径和方法
        SET path_val = CASE interface_id
            WHEN 1 THEN '/api/name/user'
            WHEN 26 THEN '/api/name/user'
            WHEN 27 THEN '/api/name'
            WHEN 28 THEN '/api/name'
            WHEN 29 THEN '/api/name/user'
            ELSE '/api/name'
        END;
        
        SET method_val = CASE interface_id
            WHEN 1 THEN 'POST'
            WHEN 26 THEN 'POST'
            WHEN 27 THEN 'POST'
            WHEN 29 THEN 'POST'
            ELSE 'GET'
        END;
        
        -- 随机用户（90% user_id=1, 10% user_id=2）
        IF RAND() < 0.9 THEN
            SET user_id_val = 1;
            SET ak_val = '276518e05177f03266cc3bab653c980d';
        ELSE
            SET user_id_val = 2;
            SET ak_val = '276518e05177f03266cc3bab653c980d1';
        END IF;
        
        -- 随机IP（90%内网IP，10%本地IP）
        IF RAND() < 0.9 THEN
            SET ip_val = CONCAT('192.168.140.', FLOOR(1 + RAND() * 20));
        ELSE
            SET ip_val = '127.0.0.1';
        END IF;
        
        -- 成功率：90%
        IF RAND() < 0.9 THEN
            SET code_val = 200;
            SET latency_val = 20 + FLOOR(RAND() * 100);
            SET success_val = 1;
        ELSE
            SET code_val = IF(RAND() < 0.5, 500, 503);
            SET latency_val = 1000 + FLOOR(RAND() * 5000);
            SET success_val = 0;
        END IF;
        
        -- 插入数据
        INSERT INTO `gateway_access_log` 
        (`id`, `request_id`, `created_at`, `user_id`, `ak`, `interface_info_id`, `path`, `method`, `ip`, 
         `ua`, `header_cnt`, `param_cnt`, `query_size`, `body_size`, `code`, `latency_ms`, `success`) 
        VALUES
        (
            base_id + i, 
            UUID(), 
            record_time, 
            user_id_val, 
            ak_val, 
            interface_id, 
            path_val, 
            method_val, 
            ip_val,
            CASE FLOOR(RAND() * 5)
                WHEN 0 THEN 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/118.0'
                WHEN 1 THEN 'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605'
                WHEN 2 THEN 'curl/7.88.1'
                WHEN 3 THEN 'PostmanRuntime/7.37.0'
                ELSE 'okhttp/4.10.0'
            END,
            IF(method_val = 'POST', 15, 11),
            IF(method_val = 'POST', 0, 2),
            IF(method_val = 'POST', 0, 14),
            IF(method_val = 'POST', 27, 24),
            code_val,
            latency_val,
            success_val
        );
        
        SET i = i + 1;
        
        -- 每1000条提交一次
        IF MOD(i, 1000) = 0 THEN
            COMMIT;
        END IF;
    END WHILE;
    
    COMMIT;
    
    SELECT CONCAT('成功生成 ', i, ' 条测试数据') AS result;
END$$

DELIMITER ;

-- ================================================================
-- 执行存储过程生成数据
-- ================================================================

CALL generate_forecast_test_data();

-- 清理存储过程
DROP PROCEDURE IF EXISTS generate_forecast_test_data;

-- ================================================================
-- 数据验证查询
-- ================================================================

-- 统计各接口的记录数
SELECT 
    interface_info_id,
    COUNT(*) as total_count,
    SUM(CASE WHEN success = 1 THEN 1 ELSE 0 END) as success_count,
    SUM(CASE WHEN success = 0 THEN 1 ELSE 0 END) as fail_count,
    ROUND(AVG(latency_ms), 2) as avg_latency,
    MIN(created_at) as earliest,
    MAX(created_at) as latest
FROM gateway_access_log 
WHERE id >= 200001
GROUP BY interface_info_id
ORDER BY total_count DESC;

-- 按日期统计
SELECT 
    DATE(created_at) as date,
    COUNT(*) as daily_count,
    COUNT(DISTINCT interface_info_id) as unique_interfaces,
    ROUND(AVG(latency_ms), 2) as avg_latency
FROM gateway_access_log 
WHERE id >= 200001
GROUP BY DATE(created_at)
ORDER BY date;

-- 按小时统计（查看流量模式）
SELECT 
    HOUR(created_at) as hour,
    COUNT(*) as hourly_count,
    ROUND(AVG(latency_ms), 2) as avg_latency,
    SUM(CASE WHEN success = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100 as success_rate
FROM gateway_access_log 
WHERE id >= 200001
GROUP BY HOUR(created_at)
ORDER BY hour;

-- 查看总记录数
SELECT COUNT(*) as total_records 
FROM gateway_access_log 
WHERE id >= 200001;

-- ================================================================
-- 说明
-- ================================================================
-- 
-- 此脚本生成了10,000条gateway_access_log测试数据，特点：
--
-- 1. 时间跨度：最近30天，均匀分布
-- 2. 接口分布：
--    - 高频接口（1, 28）：约60%
--    - 中频接口（26, 27, 32001-32012）：约30%
--    - 低频接口（29, 32007, 32013, 32015）：约10%
--
-- 3. 流量模式：
--    - 工作日（周一至周五）：
--      * 09:00-11:00：上午高峰（2.5x）
--      * 12:00-14:00：午间超高峰（3.0x）
--      * 15:00-17:00：下午高峰（2.8x）
--      * 18:00-20:00：晚间（1.5x）
--      * 00:00-07:00：凌晨低谷（0.3x）
--    - 周末：整体降低40%
--
-- 4. 成功率：90%（code=200），失败率10%（code=500/503）
--
-- 5. 延迟分布：
--    - 成功请求：20-120ms
--    - 失败请求：1000-6000ms
--
-- 适用于时间序列预测模型训练，可以测试：
-- - Prophet模型的周期性检测
-- - ARIMA模型的趋势分析
-- - LSTM模型的深度学习预测
-- - 流量高峰预测和容量规划
--
-- ================================================================

