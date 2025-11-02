package com.cui.project.config;


import lombok.extern.slf4j.Slf4j;
import org.springframework.aop.interceptor.AsyncUncaughtExceptionHandler;
import org.springframework.context.annotation.Configuration;
import org.springframework.scheduling.annotation.AsyncConfigurer;
import org.springframework.scheduling.concurrent.ThreadPoolTaskExecutor;


import java.util.concurrent.Executor;
import java.util.concurrent.ThreadPoolExecutor;


@Configuration
@Slf4j
public class ThreadPoolConfig implements AsyncConfigurer {



    /**
     * 配置默认的 @Async 线程池
     *
     * 使用场景：
     * - 当 @Async 注解没有指定线程池名称时，使用此线程池
     * - 兜底保护，避免使用系统默认的 SimpleAsyncTaskExecutor
     *
     * 配置说明：
     * - 核心线程 5：通用场景
     * - 最大线程 20：较高的并发能力
     * - 队列 100：适中的缓冲区
     */
    @Override
    public Executor getAsyncExecutor() {

        ThreadPoolTaskExecutor executor = new ThreadPoolTaskExecutor();

        executor.setCorePoolSize(5);
        executor.setMaxPoolSize(20);
        executor.setQueueCapacity(100);
        executor.setThreadNamePrefix("async-default-");
        executor.setKeepAliveSeconds(60);
        executor.setRejectedExecutionHandler(new ThreadPoolExecutor.CallerRunsPolicy());
        executor.setWaitForTasksToCompleteOnShutdown(true);
        executor.setAwaitTerminationSeconds(10);

        executor.initialize();
        log.info("初始化默认异步线程池: core={}, max={}",
                executor.getCorePoolSize(), executor.getMaxPoolSize());
        return executor;
    }


    /**
     * 异步任务异常处理器
     *
     * 功能：
     * - 捕获所有异步任务中未被捕获的异常
     * - 记录详细的错误日志
     * - 避免异常被静默吞掉
     */
    @Override
    public AsyncUncaughtExceptionHandler getAsyncUncaughtExceptionHandler() {
        return (ex, method, params) -> {
            log.error("========================================");
            log.error("异步任务执行失败");
            log.error("方法名: {}", method.getName());
            log.error("参数: {}", params);
            log.error("异常类型: {}", ex.getClass().getName());
            log.error("异常信息: {}", ex.getMessage());
            log.error("========================================", ex);
        };
    }
}
