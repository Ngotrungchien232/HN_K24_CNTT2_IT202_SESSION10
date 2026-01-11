use social_network_pro;



explain analyze
select post_id, content, created_at 
from posts 
where user_id = 1 and created_at like '2026%';

-- 2. tạo index phức hợp cho cột created_at và user_id
create index idx_created_at_user_id on posts(created_at, user_id);

-- 3. kiểm tra lại hiệu năng sau khi có index (tối ưu hơn)
explain analyze
select post_id, content, created_at 
from posts 
where user_id = 1 and created_at like '2026%';

-- 1. kiểm tra hiệu năng tìm email trước khi có index
explain analyze
select user_id, username, email 
from users 
where email = 'an@gmail.com';

-- 2. tạo unique index cho cột email
create unique index idx_email on users(email);

-- 3. kiểm tra lại hiệu năng sau khi có index
explain analyze
select user_id, username, email 
from users 
where email = 'an@gmail.com';


-- xóa index bảng posts
drop index idx_created_at_user_id on posts;

-- xóa index bảng users
drop index idx_email on users;