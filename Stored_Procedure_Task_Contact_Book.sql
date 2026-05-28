create database contact_book;
use contact_book;

create table contact(
contact_id int auto_increment primary key,
customer_name varchar(100) not null,
phone_number char(10) not null unique,
email varchar(55),
city varchar(61),
created_at date default (curdate())
);

select * from contact;

-- 1. add contact
delimiter $$
create procedure add_contact(in name varchar(51), in number char(10), in e_email varchar(100), in c_city varchar(71))
begin
    if name is null or name = '' then 
        select 'Error: name cannot be empty' as status;
	elseif number is null or number = '' then
        select 'Error: number cannot be empty' as status;
	else 
        insert into contact(customer_name, phone_number, email, city) values (name, number, e_email, c_city);
        select last_insert_id() as contact_id, 'inserted successfully' as status;
	end if;
end $$
delimiter ;


call add_contact('', '9841000001', '', ''); -- this is for name error
call add_contact('Ram Sharma', '', '', ''); -- this is for number error
call add_contact('Ram Sharma', '9841000001', 'ram@gmail.com', 'Kathmandu');
call add_contact('Bikram Thapa', '9841000002', 'bikram@gmail.com', 'Bhaktapur');
call add_contact('Ramesh Karki', '9841000003', 'ramesh@gmail.com', 'Lalitpur');



-- 2.Search_contact
delimiter $$
create procedure search_contact(in name varchar(71))
begin 
    if name is null or name = '' then
        select 'Error: name cannot be empty' as status;
	else 
        select * from contact where customer_name like concat('%', name, '%');
	end if;
end $$
delimiter ;

call search_contact(''); -- this is for name error
call search_contact('ram');



-- 3.update_phone
delimiter $$
create procedure update_phone(in user_id int, in number char(10))
begin 
    declare v_count int;
    select count(*) into v_count from contact where contact_id = user_id;
    if user_id is null then
        select 'Error: contact_id cannot be empty' as status;
	elseif number is null or number = '' then 
        select 'Error: number cannot be empty' as status;
	elseif v_count = 0 then
        select 'Error: contact_id is not found' as status;
	else
        update contact set phone_number = number where contact_id = user_id;
        select 'Updated successfully' as status;
	end if;
end $$
delimiter ;


call update_phone(999, '9851000002'); -- contact not found
call update_phone(1, '');             -- empty number error
call update_phone(1, '9851000001');   -- valid update



-- 4.delete_contact
delimiter $$
create procedure delete_contact(in user_id int)
begin
    declare v_count int;
        select count(*) into v_count from contact where contact_id = user_id;
	if user_id is null then
        select 'Error: contact_id cannot be empty' as status;
	elseif v_count = 0 then
        select 'Error: contact_id is not found' as status;
	else
        delete from contact where contact_id = user_id;
        select 'Deleted successfully' as status;
	end if;
end $$
delimiter ;
 

call delete_contact(999);  -- contact not found
call delete_contact(null); -- null error
call delete_contact(3);    -- valid delete

