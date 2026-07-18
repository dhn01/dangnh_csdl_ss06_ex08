-- Create table Orders, Customer
CREATE TABLE Customer
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Orders
(
    id           SERIAL PRIMARY KEY,
    customer_id  INT REFERENCES Customer (id),
    order_date   DATE,
    total_amount NUMERIC(10, 2)
);

-- Hiển thị tên khách hàng và tổng tiền đã mua, sắp xếp theo tổng tiền giảm dần
select c.name, sum(o.total_amount) "Tổng tiền"
from Customer c
         join Orders o on c.id = o.customer_id
group by c.id, c.name
order by "Tổng tiền" desc;

-- Tìm khách hàng có tổng chi tiêu cao nhất (dùng Subquery với MAX)
select c.id, c.name, sum(o.total_amount)
from Customer c
         join Orders o on c.id = o.customer_id
group by c.id, c.name
having sum(o.total_amount) = (select max(tong)
                              from (select sum(o1.total_amount) tong
                                    from Orders o1
                                    group by o1.customer_id) tmp);

-- Liệt kê khách hàng chưa từng mua hàng (LEFT JOIN + IS NULL)
select c.id, c.name
from Customer c
         left join Orders o on c.id = o.customer_id
where o.id is null;

-- Hiển thị khách hàng có tổng chi tiêu > trung bình của toàn bộ khách hàng (dùng Subquery trong HAVING)
select c.id, c.name, sum(o.total_amount)
from Customer c
         join Orders o on c.id = o.customer_id
group by c.id, c.name
having sum(o.total_amount) > (select avg(tong)
                              from (select sum(o1.total_amount) tong
                                    from Orders o1
                                    group by o1.customer_id) tmp);