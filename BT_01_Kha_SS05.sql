
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    quantity INT,
    total_price DECIMAL(10,2)
);

INSERT INTO products (product_id, product_name, category) VALUES
(1, 'Laptop Dell', 'Electronics'),
(2, 'IPhone 15', 'Electronics'),
(3, 'Bàn học gỗ', 'Furniture'),
(4, 'Ghế xoay', 'Furniture');

INSERT INTO orders (order_id, product_id, quantity, total_price) VALUES
(101, 1, 2, 2200),
(102, 2, 3, 3300),
(103, 3, 5, 2500),
(104, 4, 4, 1600),
(105, 1, 1, 1100);
SELECT * FROM products;
SELECT * FROM orders;
-- YÊU CẦU 1: Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
--            a. Hiển thị: product_name, total_revenue
SELECT 
    products.category AS danh_muc,
    SUM(orders.total_price) AS total_sales,
    SUM(orders.quantity) AS total_quantity
FROM products
INNER JOIN orders ON products.product_id = orders.product_id
GROUP BY products.category;

-- 2. Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000

SELECT 
    products.category AS danh_muc,
    SUM(orders.total_price) AS total_sales,
    SUM(orders.quantity) AS total_quantity
FROM products
INNER JOIN orders ON products.product_id = orders.product_id
GROUP BY products.category
HAVING SUM(orders.total_price) > 2000;

-- 3. Sắp xếp kết quả theo tổng doanh thu giảm dần

SELECT 
    products.category AS danh_muc,
    SUM(orders.total_price) AS total_sales,
    SUM(orders.quantity) AS total_quantity
FROM products
INNER JOIN orders ON products.product_id = orders.product_id
GROUP BY products.category
HAVING SUM(orders.total_price) > 2000
ORDER BY total_sales DESC;

Select p1.product_id, o1.order_id, max(total_revenue) as doanh_thu_cao_nhat
from products p1 join orders o1 on p1.product_id = o1.product_id
having max(total_revue) in
(Select p.product_id, sum(total_price) as total_revenue
from products p join orders o on p.product_id = o.product_id
group by p.product_id)

SELECT 
    products.product_id
FROM products
WHERE (SELECT SUM(orders.total_price) 
       FROM orders 
       WHERE orders.product_id = products.product_id) = 
      (SELECT MAX(revenue) 
       FROM (SELECT SUM(total_price) AS revenue 
             FROM orders 
             GROUP BY product_id) AS max_revenue);