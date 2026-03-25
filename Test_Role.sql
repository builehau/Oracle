-- Xem báo cáo doanh thu (dành cho Quản lý)
SELECT * FROM SNEAKER_STORE.vw_daily_revenue;

-- Xem cảnh báo tồn kho thấp (dành cho NV Kho & Quản lý)
SELECT * FROM SNEAKER_STORE.vw_product_stock_warning;

-- Xem giỏ hàng + hóa đơn (dành cho Thu ngân)
SELECT * FROM SNEAKER_STORE.vw_cart_invoice_status;

-- Xem chi tiết hóa đơn
SELECT * FROM SNEAKER_STORE.vw_invoice_detail;



BEGIN
    pkg_product_management.add_product('SPTEST03', 'Giày Test', 3, 'Trắng', 40, 1800000, 50, 'TEST003', 'Mô tả', 3);
END;
/

BEGIN
    SNEAKER_STORE.pkg_product_management.add_product('SPTEST04', 'Giày Test', 4, 'Trắng', 40, 1800000, 50, 'TEST003', 'Mô tả', 3);
END;
/


SELECT * FROM SNEAKER_STORE.products WHERE ma_sp = 'SPTEST03';
SELECT * FROM SNEAKER_STORE.warehouses WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SPTEST03');
SELECT * FROM SNEAKER_STORE.price_history WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SPTEST03');


--Thêm sản phẩm mới
BEGIN
    SNEAKER_STORE.sp_add_product('SP888', 'Giày Test Quản Lý', 1, 'Đen', 42, 2500000, 100, '9999999999', 'Mô tả test', 1);
END;
/


SELECT * FROM SNEAKER_STORE.products WHERE ma_sp = 'SP888';
SELECT * FROM SNEAKER_STORE.warehouses WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SP999');
SELECT * FROM SNEAKER_STORE.price_history WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SP999');

BEGIN
    SNEAKER_STORE.sp_delete_product(23);
END;
/
--Cập nhật thông tin sản phẩ
------------------------------------------------------------------------------------------

-- 1–5: QUẢN LÝ SẢN PHẨM (chạy dưới quanly1 hoặc nv_kho1)

-- UC 1: Thêm sản phẩm mới
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_add_product('SPTEST99', 'Giày Test 99', 1, 'Đen', 42, 2500000, 100, '9999999999', 'Mô tả test', 1);
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.products WHERE ma_sp = 'SPTEST99';
SELECT * FROM SNEAKER_STORE.warehouses WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SPTEST99');
SELECT * FROM SNEAKER_STORE.price_history WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SPTEST99');

-- UC 2: Cập nhật thông tin sản phẩm
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_update_product(1, 'Giày Đã Sửa', 'Xanh Lá', 40, 'Mô tả cập nhật');
END;
/
-- Kiểm tra kết quả
SELECT ten_sp, mau_sac, kich_co, mo_ta FROM SNEAKER_STORE.products WHERE id = 1;

SELECT ten_sp, mau_sac, kich_co, mo_ta FROM SNEAKER_STORE.products WHERE ma_sp = 'SP002';
-- UC 3: Nhập / xuất kho
-- Role: nv_kho1
BEGIN
    SNEAKER_STORE.sp_update_stock(1, 30, 'IN');  -- Nhập 30 cái
END;
/
BEGIN
    SNEAKER_STORE.sp_update_stock(2, 50, 'IN');  -- Nhập 30 cái
END;
/
-- Kiểm tra kết quả
SELECT so_luong FROM SNEAKER_STORE.products WHERE id = 1;
SELECT so_luong_ton FROM SNEAKER_STORE.warehouses WHERE ma_sp = 1;
SELECT so_luong FROM SNEAKER_STORE.products WHERE id = 2;
SELECT so_luong_ton FROM SNEAKER_STORE.warehouses WHERE ma_sp = 2;
-- UC 4: Xóa sản phẩm
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_delete_product(999);  -- Thay 999 bằng ID sản phẩm chưa bán
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.products WHERE id = 999;  -- Nên không còn dòng

-- UC 5: Cập nhật giá bán + lưu lịch sử
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_update_product_price(1, 2600000);
END;
/
-- Kiểm tra kết quả
SELECT gia_ban FROM SNEAKER_STORE.products WHERE id = 1;
SELECT * FROM SNEAKER_STORE.price_history WHERE ma_sp = 1 ORDER BY ngay_cap_nhat DESC;

-- 6–17: GIỎ HÀNG & HÓA ĐƠN (chạy dưới thungan1)
-- UC 10: Tính và cập nhật tổng tiền giỏ (tự động)
-- Role: hệ thống (trigger tự chạy sau UC 7–9)
-- Kiểm tra kết quả

SELECT tong_tien FROM SNEAKER_STORE.carts WHERE id = 1;


-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.invoices WHERE ma_gh = 1 ORDER BY id DESC;

-- UC 12: Cập nhật tổng tiền hóa đơn (tự động)
-- Role: hệ thống
-- Kiểm tra kết quả
SELECT tong_tien FROM SNEAKER_STORE.invoices WHERE id = (SELECT MAX(id) FROM SNEAKER_STORE.invoices WHERE ma_gh = 1);


-- Kiểm tra kết quả
SELECT trang_thai FROM SNEAKER_STORE.invoices WHERE id = 1;

-- UC 14: Hủy hóa đơn
-- Role: thungan1
BEGIN
    SNEAKER_STORE.sp_cancel_invoice(2);  -- Hóa đơn ID=2 chưa TT
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.invoices WHERE id = 2;

-- UC 15–17: Đồng bộ giỏ → hóa đơn, giảm tồn kho, kiểm tra tồn kho
-- Role: hệ thống (trigger tự chạy)
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.invoice_details WHERE ma_hd = 1;
SELECT so_luong FROM SNEAKER_STORE.products WHERE id = 1;







-- 18–26: KHÁCH HÀNG & BÁO CÁO


-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.customers WHERE ma_kh = 'KH999';


-- Kiểm tra kết quả
SELECT ten_kh, sdt, email, dia_chi FROM SNEAKER_STORE.customers WHERE id = 1;


-- Kiểm tra kết quả
SELECT diem_tich_luy, loai_kh FROM SNEAKER_STORE.customers WHERE id = 1;

-- UC 21: Xem thông tin sản phẩm chi tiết
-- Role: bất kỳ
SELECT * FROM SNEAKER_STORE.vw_product_full_info;






-- UC 22: Xem trạng thái giỏ & hóa đơn
-- Role: thungan1
SELECT * FROM SNEAKER_STORE.vw_cart_invoice_status;

-- UC 23: Xem chi tiết hóa đơn
-- Role: thungan1
SELECT * FROM SNEAKER_STORE.vw_invoice_detail WHERE ma_hoa_don = 1;  -- Thay ID hóa đơn

-- UC 24: Xem danh sách khách hàng VIP
-- Role: quanly1
SELECT * FROM SNEAKER_STORE.vw_vip_customers;

-- UC 25: Xem doanh thu theo ngày
-- Role: quanly1
SELECT * FROM SNEAKER_STORE.vw_daily_revenue;

-- UC 26: Cảnh báo tồn kho thấp
-- Role: nv_kho1 hoặc quanly1
SELECT * FROM SNEAKER_STORE.vw_product_stock_warning;
--------------------------------------------
-- Kiểm tra
SELECT diem_tich_luy, loai_kh FROM customers WHERE id = 1;
-- UC 21: Xem thông tin sản phẩm chi tiết
-- Role: bất kỳ
SELECT * FROM SNEAKER_STORE.vw_product_full_info;
-- UC 22: Xem trạng thái giỏ & hóa đơn
-- Role: thungan1
SELECT * FROM SNEAKER_STORE.vw_cart_invoice_status;
-- UC 23: Xem chi tiết hóa đơn
-- Role: thungan1
SELECT * FROM SNEAKER_STORE.vw_invoice_detail WHERE ma_hoa_don = 1;  -- Thay ID hóa đơn
-- UC 24: Xem danh sách khách hàng VIP
-- Role: quanly1
SELECT * FROM SNEAKER_STORE.vw_vip_customers;
-- UC 25: Xem doanh thu theo ngày
-- Role: quanly1
SELECT * FROM SNEAKER_STORE.vw_daily_revenue;
-- UC 26: Cảnh báo tồn kho thấp
-- Role: nv_kho1 hoặc quanly1
SELECT * FROM SNEAKER_STORE.vw_product_stock_warning;









-----------------------------------------
-- =============================================
-- FILE TEST 26 USE CASE – ĐÃ SỬA LỖI CÚ PHÁP & QUYỀN
-- Chạy từng khối (F5), thay ID thực tế nếu cần
-- =============================================

-- 1–5: QUẢN LÝ SẢN PHẨM (chạy dưới quanly1 hoặc nv_kho1)

-- UC 1: Thêm sản phẩm mới
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_add_product('SPTEST99', 'Giày Test 99', 1, 'Đen', 42, 2500000, 100, '9999999999', 'Mô tả test', 1);
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.products WHERE ma_sp = 'SPTEST99';
SELECT * FROM SNEAKER_STORE.warehouses WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SPTEST99');
SELECT * FROM SNEAKER_STORE.price_history WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SPTEST99');


SELECT * FROM SNEAKER_STORE.products WHERE id = 2;




-- UC 2: Cập nhật thông tin sản phẩm
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_update_product(1, 'Giày Đã Sửa', 'Xanh Lá', 43, 'Mô tả cập nhật');
END;
/
-- Kiểm tra kết quả
SELECT ten_sp, mau_sac, kich_co, mo_ta FROM SNEAKER_STORE.products WHERE id = 1;

-- UC 3: Nhập / xuất kho
-- Role: nv_kho1
BEGIN
    SNEAKER_STORE.sp_update_stock(1, 30, 'IN');  -- Nhập 30 cái
END;
/
-- Kiểm tra kết quả
SELECT so_luong FROM SNEAKER_STORE.products WHERE id = 1;
SELECT so_luong_ton FROM SNEAKER_STORE.warehouses WHERE ma_sp = 1;

-- UC 4: Xóa sản phẩm
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_delete_product(999);  -- Thay 999 bằng ID sản phẩm chưa bán
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.products WHERE id = 999;

-- UC 5: Cập nhật giá bán + lưu lịch sử
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_update_product_price(1, 2600000);
END;
/
-- Kiểm tra kết quả
SELECT gia_ban FROM SNEAKER_STORE.products WHERE id = 1;
SELECT * FROM SNEAKER_STORE.price_history WHERE ma_sp = 1 ORDER BY ngay_cap_nhat DESC;

-- 6–17: GIỎ HÀNG & HÓA ĐƠN (chạy dưới thungan1)

-- UC 6: Tạo giỏ hàng mới (dùng ma_kh chưa có giỏ)
-- Role: thungan1
-- Trước tiên kiểm tra khách nào chưa có giỏ
SELECT ma_kh, ten_kh FROM customers WHERE id NOT IN (SELECT ma_kh FROM carts WHERE trang_thai IN ('Đang mua', 'Đang xử lý'));
-- Giả sử ma_kh = 999 chưa có giỏ → test
BEGIN
    SNEAKER_STORE.sp_create_cart(999);  -- Thay 999 bằng ma_kh chưa có giỏ
END;
/
-- Nếu muốn test với ma_kh = 1: Xóa giỏ cũ trước
DELETE FROM SNEAKER_STORE.carts WHERE ma_kh = 1 AND trang_thai IN ('Đang mua', 'Đang xử lý');
COMMIT;
BEGIN
    SNEAKER_STORE.sp_create_cart(1);
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.carts WHERE ma_kh = 1 ORDER BY id DESC;

-- UC 7: Thêm sản phẩm vào giỏ
-- Role: thungan1
BEGIN
    SNEAKER_STORE.sp_add_to_cart(1, 1, 2);  -- Giỏ ID=1, SP ID=1, SL=2
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.cart_details WHERE ma_gh = 1;
SELECT tong_tien FROM SNEAKER_STORE.carts WHERE id = 1;

-- UC 8: Cập nhật số lượng trong giỏ
-- Role: thungan1
BEGIN
    SNEAKER_STORE.sp_update_cart_item(1, 1, 3);
END;
/
-- Kiểm tra kết quả
SELECT so_luong FROM SNEAKER_STORE.cart_details WHERE ma_gh = 1 AND ma_sp = 1;
SELECT tong_tien FROM SNEAKER_STORE.carts WHERE id = 1;

-- UC 9: Xóa sản phẩm khỏi giỏ
-- Role: thungan1
BEGIN
    SNEAKER_STORE.sp_remove_from_cart(1, 1);
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.cart_details WHERE ma_gh = 1;

-- UC 10: Tính và cập nhật tổng tiền giỏ (tự động)
-- Role: hệ thống (trigger tự chạy sau UC 7–9)
-- Kiểm tra kết quả
SELECT tong_tien FROM SNEAKER_STORE.carts WHERE id = 1;

-- UC 11: Tạo hóa đơn từ giỏ hàng
-- Role: thungan1
BEGIN
    SNEAKER_STORE.sp_create_invoice(1, 1);  -- Giỏ ID=1, NV ID=1
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.invoices WHERE ma_gh = 1 ORDER BY id DESC;

-- UC 12: Cập nhật tổng tiền hóa đơn (tự động)
-- Role: hệ thống
-- Kiểm tra kết quả
SELECT tong_tien FROM SNEAKER_STORE.invoices WHERE id = (SELECT MAX(id) FROM SNEAKER_STORE.invoices WHERE ma_gh = 1);

-- UC 13: Xác nhận thanh toán hóa đơn
-- Role: thungan1
BEGIN
    SNEAKER_STORE.sp_confirm_payment(1);  -- Hóa đơn ID=1
END;
/
-- Kiểm tra kết quả
SELECT trang_thai FROM SNEAKER_STORE.invoices WHERE id = 1;

-- UC 14: Hủy hóa đơn
-- Role: thungan1
BEGIN
    SNEAKER_STORE.sp_cancel_invoice(2);  -- Hóa đơn ID=2 chưa TT
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.invoices WHERE id = 2;

-- 18–26: KHÁCH HÀNG & BÁO CÁO

-- UC 18: Đăng ký / thêm khách hàng mới
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_add_customer('KH88', 'Khách Mới', '090999999', 'test8@gmail.com', 'Hà Nội');
END;
/
-- Kiểm tra kết quả
SELECT * FROM SNEAKER_STORE.customers WHERE ma_kh = 'KH999';

-- UC 19: Cập nhật thông tin khách hàng
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_update_customer(1, 'Tên Mới', '0911111111', 'emailmoi@gmail.com', 'TP HCM');
END;
/
-- Kiểm tra kết quả
SELECT ten_kh, sdt, email, dia_chi FROM SNEAKER_STORE.customers WHERE id = 1;

-- UC 20: Cập nhật điểm tích lũy
-- Role: thungan1 hoặc quanly1
BEGIN
    SNEAKER_STORE.sp_update_loyalty_point(1, 500);
END;
/
-- Kiểm tra kết quả
SELECT diem_tich_luy, loai_kh FROM SNEAKER_STORE.customers WHERE id = 1;

-- UC 21: Xem thông tin sản phẩm chi tiết
-- Role: bất kỳ
SELECT * FROM SNEAKER_STORE.vw_product_full_info;

-- UC 22: Xem trạng thái giỏ & hóa đơn
-- Role: thungan1
SELECT * FROM SNEAKER_STORE.vw_cart_invoice_status;

-- UC 23: Xem chi tiết hóa đơn
-- Role: thungan1
SELECT * FROM SNEAKER_STORE.vw_invoice_detail WHERE ma_hoa_don = 1;  -- Thay ID hóa đơn

-- UC 24: Xem danh sách khách hàng VIP
-- Role: quanly1
SELECT * FROM SNEAKER_STORE.vw_vip_customers;

-- UC 25: Xem doanh thu theo ngày
-- Role: quanly1
SELECT * FROM SNEAKER_STORE.vw_daily_revenue;

-- UC 26: Cảnh báo tồn kho thấp
-- Role: nv_kho1 hoặc quanly1
SELECT * FROM SNEAKER_STORE.vw_product_stock_warning;

