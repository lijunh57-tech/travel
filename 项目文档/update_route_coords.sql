-- 为route_recommend表添加经纬度字段
-- 执行此脚本更新数据库结构

ALTER TABLE `route_recommend` 
ADD COLUMN `start_lng` DOUBLE DEFAULT NULL COMMENT '起点经度' AFTER `start_point`,
ADD COLUMN `start_lat` DOUBLE DEFAULT NULL COMMENT '起点纬度' AFTER `start_lng`,
ADD COLUMN `end_lng` DOUBLE DEFAULT NULL COMMENT '终点经度' AFTER `end_point`,
ADD COLUMN `end_lat` DOUBLE DEFAULT NULL COMMENT '终点纬度' AFTER `end_lng`;

-- 更新路线2（南京秋景打卡游）的坐标数据
-- 起点：中山陵停车场 -> 终点：音乐台
UPDATE `route_recommend` 
SET start_lng = 118.8600, start_lat = 32.0580,
    end_lng = 118.8570, end_lat = 32.0570
WHERE route_id = 2;

-- 更新路线1（南京一日精华游）的坐标数据
-- 起点：南京站 -> 终点：明孝陵景区
UPDATE `route_recommend` 
SET start_lng = 118.7870, start_lat = 32.0860,
    end_lng = 118.8742, end_lat = 32.0580
WHERE route_id = 1;

-- 更新路线3（南京佛系祈福游）的坐标数据
-- 起点：牛首山景区 -> 终点：鸡鸣寺
UPDATE `route_recommend` 
SET start_lng = 118.7430, start_lat = 31.8930,
    end_lng = 118.8020, end_lat = 32.0320
WHERE route_id = 3;