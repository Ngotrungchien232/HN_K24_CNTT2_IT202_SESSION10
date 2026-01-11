create database if not exists session10_ex1;
use session10_ex1;

-- 1. tạo bảng
create table users (
  user_id int auto_increment primary key,
  username varchar(50) unique not null,
  full_name varchar(100) not null,
  gender enum('Nam', 'Nữ') not null default 'Nam',
  email varchar(100) unique not null,
  password varchar(100) not null,
  birthdate date,
  hometown varchar(100),
  created_at datetime default current_timestamp
);

create table posts (
  post_id int auto_increment primary key,
  user_id int not null,
  content text not null,
  created_at datetime default current_timestamp,
  constraint posts_fk_users foreign key (user_id) references users(user_id)
);

create table comments (
  comment_id int auto_increment primary key,
  post_id int not null,
  user_id int not null,
  content text not null,
  created_at datetime default current_timestamp,
  constraint comments_fk_posts foreign key (post_id) references posts(post_id) on delete cascade,
  constraint comments_fk_users foreign key (user_id) references users(user_id)
);

create table likes (
  post_id int not null,
  user_id int not null,
  created_at datetime default current_timestamp,
  primary key (post_id, user_id),
  constraint likes_fk_posts foreign key (post_id) references posts(post_id) on delete cascade,
  constraint likes_fk_users foreign key (user_id) references users(user_id)
);

create table friends (
  user_id int not null,
  friend_id int not null,
  status enum('pending','accepted','blocked') default 'pending',
  created_at datetime default current_timestamp,
  primary key (user_id, friend_id),
  constraint friends_fk_user1 foreign key (user_id) references users(user_id),
  constraint friends_fk_user2 foreign key (friend_id) references users(user_id)
);

create table messages (
  message_id int auto_increment primary key,
  sender_id int not null,
  receiver_id int not null,
  content text not null,
  created_at datetime default current_timestamp,
  constraint messages_fk_sender foreign key (sender_id) references users(user_id),
  constraint messages_fk_receiver foreign key (receiver_id) references users(user_id)
);

create table notifications (
  notification_id int auto_increment primary key,
  user_id int not null,
  type varchar(50),
  content varchar(255),
  is_read boolean default false,
  created_at datetime default current_timestamp,
  constraint notifications_fk_users foreign key (user_id) references users(user_id)
);

-- 2. thêm dữ liệu
insert into users (username, full_name, gender, email, password, birthdate, hometown) values
('an', 'Nguyễn Văn An', 'Nam', 'an@gmail.com', '123', '1990-01-01', 'Hà Nội'),
('binh', 'Trần Thị Bình', 'Nữ', 'binh@gmail.com', '123', '1992-02-15', 'TP.HCM'),
('chi', 'Lê Minh Chi', 'Nữ', 'chi@gmail.com', '123', '1991-03-10', 'Đà Nẵng'),
('duy', 'Phạm Quốc Duy', 'Nam', 'duy@gmail.com', '123', '1990-05-20', 'Hải Phòng'),
('ha', 'Vũ Thu Hà', 'Nữ', 'ha@gmail.com', '123', '1994-07-25', 'Hà Nội'),
('hieu', 'Đặng Hữu Hiếu', 'Nam', 'hieu@gmail.com', '123', '1993-11-30', 'TP.HCM'),
('hoa', 'Ngô Mai Hoa', 'Nữ', 'hoa@gmail.com', '123', '1995-04-18', 'Đà Nẵng'),
('khanh', 'Bùi Khánh Linh', 'Nữ', 'khanh@gmail.com', '123', '1992-09-12', 'TP.HCM'),
('lam', 'Hoàng Đức Lâm', 'Nam', 'lam@gmail.com', '123', '1991-10-05', 'Hà Nội'),
('linh', 'Phan Mỹ Linh', 'Nữ', 'linh@gmail.com', '123', '1994-06-22', 'Đà Nẵng'),
('minh', 'Nguyễn Minh', 'Nam', 'minh@gmail.com', '123', '1990-12-01', 'Hà Nội'),
('nam', 'Trần Quốc Nam', 'Nam', 'nam@gmail.com', '123', '1992-02-05', 'TP.HCM'),
('nga', 'Lý Thúy Nga', 'Nữ', 'nga@gmail.com', '123', '1993-08-16', 'Hà Nội'),
('nhan', 'Đỗ Hoàng Nhân', 'Nam', 'nhan@gmail.com', '123', '1991-04-20', 'TP.HCM'),
('phuong', 'Tạ Kim Phương', 'Nữ', 'phuong@gmail.com', '123', '1990-05-14', 'Đà Nẵng'),
('quang', 'Lê Quang', 'Nam', 'quang@gmail.com', '123', '1992-09-25', 'Hà Nội'),
('son', 'Nguyễn Thành Sơn', 'Nam', 'son@gmail.com', '123', '1994-03-19', 'TP.HCM'),
('thao', 'Trần Thảo', 'Nữ', 'thao@gmail.com', '123', '1993-11-07', 'Đà Nẵng'),
('trang', 'Phạm Thu Trang', 'Nữ', 'trang@gmail.com', '123', '1995-06-02', 'Hà Nội'),
('tuan', 'Đinh Minh Tuấn', 'Nam', 'tuan@gmail.com', '123', '1990-07-30', 'TP.HCM'),
('dung', 'Hoàng Tuấn Dũng', 'Nam', 'dung@gmail.com', '123', '1993-05-10', 'Hải Phòng'),
('yen', 'Phạm Hải Yến', 'Nữ', 'yen@gmail.com', '123', '1995-08-22', 'Hà Nội'),
('thanh', 'Lê Văn Thành', 'Nam', 'thanh@gmail.com', '123', '1991-12-15', 'Cần Thơ'),
('mai', 'Nguyễn Tuyết Mai', 'Nữ', 'mai@gmail.com', '123', '1994-02-28', 'TP.HCM'),
('vinh', 'Trần Quang Vinh', 'Nam', 'vinh@gmail.com', '123', '1992-09-05', 'Đà Nẵng');

-- thêm dữ liệu cho bài tập số 2
insert into posts (user_id, content) values
(1, 'bài viết số 1 của an'),
(1, 'bài viết số 2 của an'),
(2, 'bình đăng status'),
(3, 'chi check in đà nẵng'),
(1, 'an đăng bài thứ 3');

-- 3. tạo view lấy người họ nguyễn
create or replace view view_users_firstname as
select 
    user_id, 
    username, 
    full_name, 
    email, 
    created_at
from users
where full_name like 'Nguyễn%';

-- hiển thị view
select * from view_users_firstname;

-- 4. thêm nhân viên mới và kiểm tra view
insert into users (username, full_name, email, password, gender, hometown) 
values ('nguyen_moi', 'Nguyễn Văn Mới', 'new_nguyen@gmail.com', 'pass123', 'Nam', 'Hà Nội');

select * from view_users_firstname;

-- 5. xóa nhân viên vừa thêm và kiểm tra view
delete from users where username = 'nguyen_moi';

select * from view_users_firstname;

-- tiếp tục với bài tập 2 
create or replace view view_user_post as
select 
    u.user_id, 
    count(p.post_id) as total_user_post
from users u
left join posts p on u.user_id = p.user_id
group by u.user_id;

-- 3. kiểm tra view
select * from view_user_post;

-- 4. hiển thị tên và số bài viết
select 
    u.full_name, 
    v.total_user_post
from view_user_post v
join users u on v.user_id = u.user_id;