use social_network_pro;

explain analyze
select 
    u.username, 
    u.hometown, 
    p.post_id, 
    p.content
from users u
join posts p on u.user_id = p.user_id
where u.hometown = 'Hà Nội'
order by u.username desc
limit 10;

-- 2. tạo index cho cột hometown
create index idx_hometown on users(hometown);

-- 3. kiểm tra lại hiệu năng sau khi có index
explain analyze
select 
    u.username, 
    u.hometown, 
    p.post_id, 
    p.content
from users u
join posts p on u.user_id = p.user_id
where u.hometown = 'Hà Nội'
order by u.username desc
limit 10;