drop table if exists sales;
drop table if exists products;

create table products (
    product_id serial primary key,
    name varchar(50),
    stock int
);

create table sales (
    sale_id serial primary key,
    product_id int references products(product_id),
    quantity int
);

create or replace function update_stock_after_insert()
returns trigger
as $$
begin
    update products
    set stock = stock - new.quantity
    where product_id = new.product_id;

    return new;
end;
$$ language plpgsql;

create trigger trg_update_stock
after insert on sales
for each row
execute function update_stock_after_insert();

insert into products(name, stock) values
('laptop a', 10),
('phone b', 5),
('tablet c', 20);

select * from products;

insert into sales(product_id, quantity) values
(1, 3),
(2, 2),
(3, 5);

select * from products;
