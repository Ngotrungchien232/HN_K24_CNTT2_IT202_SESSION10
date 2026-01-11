use social_network_pro;

-- 2. tạo index idx_user_gender trên cột gender 
create index idx_user_gender on users(gender);

-- 3. tạo view view_user_activity thống kê bài viết và bình luận
create or replace view view_user_activity as
select 
    u.user_id, 
    count(distinct p.post_id) as total_posts,
    count(distinct c.comment_id) as total_comments
from users u
left join posts p on u.user_id = p.user_id
left join comments c on u.user_id = c.user_id
group by u.user_id;

-- 4. hiển thị view vừa tạo
select * from view_user_activity;

-- 5. truy vấn người dùng có tương tác cao (posts > 5 và comments > 20)
select 
    u.user_id,
    u.username,
    u.email,
    v.total_posts,
    v.total_comments
from view_user_activity v
join users u on v.user_id = u.user_id
where v.total_posts > 5 and v.total_comments > 20
order by v.total_comments desc
limit 5;

-- 6. xóa index sau khi xong bài (dọn dẹp)
drop index idx_user_gender on users;