------======Index cho khóa ngoại======---
-- employees
CREATE INDEX idx_employees_ma_chuc_vu
ON employees (ma_chuc_vu);

-- products
CREATE INDEX idx_products_loai_sp
ON products (loai_sp);

CREATE INDEX idx_products_ma_nsx
ON products (ma_nsx);

-- warehouses
CREATE INDEX idx_warehouses_ma_sp
ON warehouses (ma_sp);

-- price_history
CREATE INDEX idx_price_history_ma_sp
ON price_history (ma_sp);

-- carts
CREATE INDEX idx_carts_ma_kh
ON carts (ma_kh);

-- cart_details
CREATE INDEX idx_cart_details_ma_gh
ON cart_details (ma_gh);

CREATE INDEX idx_cart_details_ma_sp
ON cart_details (ma_sp);

-- invoices
CREATE INDEX idx_invoices_ma_kh
ON invoices (ma_kh);

CREATE INDEX idx_invoices_ma_gh
ON invoices (ma_gh);

CREATE INDEX idx_invoices_ma_nv
ON invoices (ma_nv);

-- invoice_details
CREATE INDEX idx_invoice_details_ma_hd
ON invoice_details (ma_hd);

CREATE INDEX idx_invoice_details_ma_sp
ON invoice_details (ma_sp);

-- employee_login
CREATE INDEX idx_employee_login_id_nv
ON employee_login (id_nv);
---======Index phục vụ tra cứu nhanh======---
-- Tìm sản phẩm theo tên
CREATE INDEX idx_products_ten_sp
ON products (ten_sp);

-- Tìm khách hàng theo tên
CREATE INDEX idx_customers_ten_kh
ON customers (ten_kh);

-- Lọc hóa đơn theo ngày
CREATE INDEX idx_invoices_ngay_lap
ON invoices (ngay_lap);

CREATE INDEX idx_products_price 
ON products (gia_ban);

CREATE INDEX idx_customers_email 
ON customers (email);

CREATE INDEX idx_invoice_status 
ON invoices (trang_thai);


