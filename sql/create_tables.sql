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
    user_id int not null,
    date date not null,
    post varchar(200) not null,
    time timestamp not null,
    views int not null,

    primary key (id),
    foreign key (user_id) references A01502948_user(id)
);