use social_network_pro;

-- 2. tạo index idx_user_gender trên cột gender của bảng users
create index idx_user_gender on users(gender);

-- 3. tạo view view_popular_posts thống kê like và comment

create or replace view view_popular_posts as
select 
    p.post_id, 
    u.username, 
    p.content, 
    count(distinct l.user_id) as total_likes, 
    count(distinct c.comment_id) as total_comments
from posts p
join users u on p.user_id = u.user_id
left join likes l on p.post_id = l.post_id
left join comments c on p.post_id = c.post_id
group by p.post_id, u.username, p.content;

-- 4. truy vấn hiển thị view vừa tạo
select * from view_popular_posts;

-- 5. tìm bài viết có tổng tương tác > 10, sắp xếp giảm dần
select 
    post_id, 
    username, 
    content, 
    total_likes, 
    total_comments, 
    (total_likes + total_comments) as total_interactions
from view_popular_posts
where (total_likes + total_comments) > 10
order by total_interactions desc;
