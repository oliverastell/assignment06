
-- INSERT INTO user (ID, user_name, first_name, last_name, password) VALUES (1, 'jparry', 'jim', 'parry', 'java');
-- INSERT INTO user (ID, user_name, first_name, last_name, password) VALUES (2, 'a-aron', 'arron', 'ferguson', 'a123');
-- INSERT INTO user (ID, user_name, first_name, last_name, password) VALUES (3, 'donna', 'donna', 'turner', 'a123');
-- INSERT INTO user (ID, user_name, first_name, last_name, password) VALUES (4, 'jason', 'jason', 'wilder', 'a123');
-- INSERT INTO user (ID, user_name, first_name, last_name, password) VALUES (5, 'keith', 'keith', 'tang', 'a123');
-- INSERT INTO user (ID, user_name, first_name, last_name, password) VALUES (6, 'arnold', 'arnold', 'schwarzenegger ', 'illbeback');

create table A01502948_user(
   id int not null auto_increment,
   user_name varchar(50) not null,
   first_name varchar(50),
   last_name varchar(50),
   email varchar(254),
   password varchar(50) not null,

   primary key (id)
);

create table A01502948_user_timeline (
     id int not null auto_increment,
     user int not null,
     date date not null,
     post varchar(200) not null,
     time timestamp not null,
     views int not null,

     primary key (id),
     foreign key (user) references A01502948_user(id)
);

-- INSERT INTO address (user_id, street, postal_code) VALUES (2, '123 street', 'x1x1x1');
-- INSERT INTO address (user_id, street, postal_code) VALUES (2, '456 ave', 'y2y2y2');
-- INSERT INTO address (user_id, street, postal_code) VALUES (5, '123 street', 'x1x1x1');
-- INSERT INTO address (user_id, street, postal_code) VALUES (5, '456 ave', 'y2y2y2');


-- users
insert into A01502948_user (id, user_name, first_name, last_name, email, password)
values (1, "hugebasket14", "Hugo", "Montgomery", "hugo.montgomery4@gmail.com", "ILoveMyMom1");
insert into A01502948_user (id, user_name, first_name, last_name, email, password)
values (2, "WestCoastKnittery", null, null, "business@westcoastknittery.ca", "K6B$XIlUHuH1!TW&ps$b");
insert into A01502948_user (id, user_name, first_name, last_name, email, password)
values (3, "JohnTheLogManLogs", "John", "Huckleberry", "JohnHuckleberry@yahoo.com", "melinda1989");

-- hugebasketball14
insert into A01502948_user_timeline (user, date, post, time, views)
values (1, "2025-01-16", "Hi guys. I love basketball!", "2025-01-16 12:21:18");
insert into A01502948_user_timeline (user, date, post, time, views)
values (1, "2025-03-02", "Thx guys I had an amazing night", "2025-03-02 16:53:06");
insert into A01502948_user_timeline (user, date, post, time, views)
values (1, "2025-06-21", "I'm nervous for my next tournament but I trained really hard to get here.", "2025-06-21 14:49:12");
insert into A01502948_user_timeline (user, date, post, time, views)
values (1, "2026-07-19", "We did it guys!!!!", "2026-07-19 15:10:51");
insert into A01502948_user_timeline (user, date, post, time, views)
values (3, "2027-01-01", "Come by and play some basketball. My address is 15024 104st", "2027-01-01 18:43:54");

-- WestCoastKnittery
insert into A01502948_user_timeline (user, date, post, time, views)
values (2, "2025-02-22", "Visit our store at westcoastknittery.ca and support local artisans.", "2025-02-22 15:51:33");
insert into A01502948_user_timeline (user, date, post, time, views)
values (2, "2025-12-25", "Happy holidays! Use code 'holiday' at checkout for a 10% discount!", "2025-12-25 13:00:38");
insert into A01502948_user_timeline (user, date, post, time, views)
values (2, "2026-02-03", "The shelves are restocked. Thank you for the patience.", "2026-02-03 16:44:29");
insert into A01502948_user_timeline (user, date, post, time, views)
values (2, "2026-11-02", "20 years ago we opened our doors. Use code '20years' at checkout for up to 50% off on select items.", "2026-11-02 15:21:24");
insert into A01502948_user_timeline (user, date, post, time, views)
values (2, "2027-01-01", "Everything is free. Take what you want.", "2026-01-01 18:42:44");

-- JohnTheLogManLogs
insert into A01502948_user_timeline (user, date, post, time, views)
values (3, "2024-02-10", "Its a great day to spend some time in the outdoors and building my beautiful wood cabin", "2026-02-01 11:45:16");
insert into A01502948_user_timeline (user, date, post, time, views)
values (3, "2025-03-21", "Love my beautiful wife. She gifted me good for my Birthday.", "2026-03-01 18:31:32");
insert into A01502948_user_timeline (user, date, post, time, views)
values (3, "2026-01-01", "My ear keeps ringing does anyone know why?", "2026-01-01 14:43:31");
insert into A01502948_user_timeline (user, date, post, time, views)
values (3, "2026-04-16", "My cabin is finished. Furnished out with plumbing and electricity. What a journey!", "2026-04-01 21:21:09");
insert into A01502948_user_timeline (user, date, post, time, views)
values (3, "2027-01-01", "The sky is so orange today Wonder why?", "2026-01-01 11:30:18");
