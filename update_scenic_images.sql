-- 更新景点图片路径
USE travel;

-- 1. 中山陵
UPDATE scenic_info SET scenic_img = '/images/scenic/zhongshanling.jpg' WHERE scenic_id = 1;

-- 2. 南京博物院
UPDATE scenic_info SET scenic_img = '/images/scenic/nanjingbowuyuan.jpg' WHERE scenic_id = 3;

-- 3. 玄武湖
UPDATE scenic_info SET scenic_img = '/images/scenic/xuanwuhu.jpg' WHERE scenic_id = 4;

-- 4. 南京大屠杀纪念馆
UPDATE scenic_info SET scenic_img = '/images/scenic/nanjingdatushaji.jpg' WHERE scenic_id = 6;

-- 验证更新
SELECT scenic_id, scenic_name, scenic_img FROM scenic_info ORDER BY scenic_id;