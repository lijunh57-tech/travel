package com.travel.common;

import java.util.HashMap;
import java.util.Map;

/**
 * 通用 API 响应结果封装类
 * @param <T> 数据的类型
 */
public class ApiResult<T> {
    private int code;          // 状态码，例如 200 表示成功，500 表示失败
    private String message;     // 提示信息
    private T data;             // 实际返回的数据
    private long timestamp;     // 时间戳（可选）
    private Map<String, Object> extra;       // 额外的数据（如分页信息）

    // 无参构造
    public ApiResult() {
        this.timestamp = System.currentTimeMillis();
    }

    // 全参构造
    public ApiResult(int code, String message, T data) {
        this.code = code;
        this.message = message;
        this.data = data;
        this.timestamp = System.currentTimeMillis();
    }

    // Getter 和 Setter
    public int getCode() {
        return code;
    }

    public void setCode(int code) {
        this.code = code;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public T getData() {
        return data;
    }

    public void setData(T data) {
        this.data = data;
    }

    public long getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(long timestamp) {
        this.timestamp = timestamp;
    }

    public Map<String, Object> getExtra() {
        return extra;
    }

    public void setExtra(Map<String, Object> extra) {
        this.extra = extra;
    }

    /**
     * 添加额外数据（如分页信息）- 双参数版本
     * @param key 键名
     * @param value 键值
     * @return 当前 ApiResult 实例（支持链式调用）
     */
    public ApiResult<T> addExtra(String key, Object value) {
        if (this.extra == null) {
            this.extra = new HashMap<>();
        }
        this.extra.put(key, value);
        return this;
    }

    /**
     * 添加额外数据（如分页信息）- 单参数版本
     * @param extra 额外的 Map 数据
     * @return 当前 ApiResult 实例（支持链式调用）
     */
    public ApiResult<T> addExtra(Map<String, Object> extra) {
        this.extra = extra;
        return this;
    }

    // ==================== 静态方法 ====================

    /**
     * 成功响应（带数据）
     */
    public static <T> ApiResult<T> success(T data) {
        ApiResult<T> result = new ApiResult<>();
        result.setCode(200);
        result.setMessage("success");
        result.setData(data);
        return result;
    }

    /**
     * 成功响应（不带数据）
     */
    public static <T> ApiResult<T> success() {
        return success(null);
    }

    /**
     * 成功响应（自定义消息）
     */
    public static <T> ApiResult<T> success(String message, T data) {
        ApiResult<T> result = new ApiResult<>();
        result.setCode(200);
        result.setMessage(message);
        result.setData(data);
        return result;
    }

    /**
     * 错误响应（默认状态码 500）
     */
    public static <T> ApiResult<T> error(String message) {
        ApiResult<T> result = new ApiResult<>();
        result.setCode(500);
        result.setMessage(message);
        result.setData(null);
        return result;
    }

    /**
     * 错误响应（自定义状态码）
     */
    public static <T> ApiResult<T> error(int code, String message) {
        ApiResult<T> result = new ApiResult<>();
        result.setCode(code);
        result.setMessage(message);
        result.setData(null);
        return result;
    }

    /**
     * 错误响应（带数据，极少用，但提供灵活性）
     */
    public static <T> ApiResult<T> error(int code, String message, T data) {
        ApiResult<T> result = new ApiResult<>();
        result.setCode(code);
        result.setMessage(message);
        result.setData(data);
        return result;
    }

    /**
     * 400 - Bad Request 错误响应
     */
    public static <T> ApiResult<T> badRequest(String message) {
        return error(400, message);
    }

    /**
     * 401 - Unauthorized 错误响应
     */
    public static <T> ApiResult<T> unauthorized(String message) {
        return error(401, message);
    }

    /**
     * 404 - Not Found 错误响应
     */
    public static <T> ApiResult<T> notFound(String message) {
        return error(404, message);
    }
}