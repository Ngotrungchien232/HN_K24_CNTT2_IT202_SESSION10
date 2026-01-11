use social_network_pro;


explain analyze
select * from users where hometown = 'Hà Nội';

-- 3. tạo index cho cột hometown
create index idx_hometown on users(hometown);

-- 4. kiểm tra lại hiệu năng khi đã có index
-- (lúc này mysql sẽ tìm kiếm nhanh hơn nhờ index lookup)
explain analyze
select * from users where hometown = 'Hà Nội';

-- 5. xóa index sau khi xong bài
drop index idx_hometown on users;