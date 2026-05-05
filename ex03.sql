create database cntt8_ex3;
use cntt8_ex3;

create table customers (
	cus_id int primary key auto_increment,
    cus_name varchar (50) not null
);

create table orders (
	or_id int primary key auto_increment,
    or_dates date default (current_date),
    total_amount decimal(10,2) not null check (total_amount >= 0),
    cus_id int,
    
    foreign key (cus_id) references customers(cus_id)
);