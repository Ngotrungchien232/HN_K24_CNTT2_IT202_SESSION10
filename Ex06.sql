use social_network_pro;

-- 2. tạo view thống kê số lượng bài viết của từng user
create or replace view view_users_summary as
select 
    u.user_id, 
    u.username, 
    count(p.post_id) as total_posts
from users u
left join posts p on u.user_id = p.user_id
group by u.user_id, u.username;

-- 3. truy vấn từ view để lấy người dùng có trên 5 bài viết
select user_id, username, total_posts
from view_users_summary
where total_posts > 5;