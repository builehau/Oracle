-------------------------------------------------------------
--NHÓM SẢN PHẨM--
--Thêm sản phẩm
CREATE OR REPLACE PROCEDURE sp_add_product (
    p_ma_sp     IN VARCHAR2,
    p_ten_sp    IN VARCHAR2,
    p_loai_sp   IN NUMBER,
    p_mau_sac   IN VARCHAR2,
    p_kich_co   IN NUMBER,
    p_gia_ban   IN NUMBER,
    p_so_luong  IN NUMBER,
    p_ma_vach   IN VARCHAR2,
    p_mo_ta     IN CLOB,
    p_ma_nsx    IN NUMBER
)
IS
    v_product_id NUMBER;
BEGIN
    INSERT INTO products (
        ma_sp, ten_sp, loai_sp, mau_sac, kich_co,
        gia_ban, so_luong, ma_vach, mo_ta, ma_nsx
    )
    VALUES (
        p_ma_sp, p_ten_sp, p_loai_sp, p_mau_sac, p_kich_co,
        p_gia_ban, p_so_luong, p_ma_vach, p_mo_ta, p_ma_nsx
    )
    RETURNING id INTO v_product_id;

    -- Ghi nhận kho ban đầu
    INSERT INTO warehouses (
        ma_kho, ma_sp, so_luong_ton
    )
    VALUES (
        'KHO-CHINH', v_product_id, p_so_luong
    );

    -- Lưu lịch sử giá
    INSERT INTO price_history (ma_sp, gia_ban)
    VALUES (v_product_id, p_gia_ban);

END;
/

--Cập nhật thông tin sản phẩm
CREATE OR REPLACE PROCEDURE sp_update_product (
    p_id        IN NUMBER,
    p_ten_sp    IN VARCHAR2,
    p_mau_sac   IN VARCHAR2,
    p_kich_co   IN NUMBER,
    p_mo_ta     IN CLOB
)
IS
BEGIN
    UPDATE products
    SET ten_sp  = p_ten_sp,
        mau_sac = p_mau_sac,
        kich_co = p_kich_co,
        mo_ta   = p_mo_ta
    WHERE id = p_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Sản phẩm không tồn tại');
    END IF;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END sp_update_product;
/


--Nhập / xuất kho

---/p_type = 'IN' (nhập) | p_type = 'OUT' (xuất)/---

CREATE OR REPLACE PROCEDURE sp_update_stock (
    p_ma_sp    IN NUMBER,
    p_quantity IN NUMBER,
    p_type     IN VARCHAR2
)
IS
    v_stock NUMBER;
BEGIN
    SELECT so_luong
    INTO v_stock
    FROM products
    WHERE id = p_ma_sp
    FOR UPDATE;

    IF p_type = 'OUT' AND v_stock < p_quantity THEN
        RAISE_APPLICATION_ERROR(-20002, 'Không đủ tồn kho');
    END IF;

    IF p_type = 'IN' THEN
        UPDATE products
        SET so_luong = so_luong + p_quantity
        WHERE id = p_ma_sp;
    ELSE
        UPDATE products
        SET so_luong = so_luong - p_quantity
        WHERE id = p_ma_sp;
    END IF;

    UPDATE warehouses
    SET so_luong_ton = so_luong_ton +
        CASE WHEN p_type = 'IN' THEN p_quantity ELSE -p_quantity END
    WHERE ma_sp = p_ma_sp;

END;
/

--Xóa sản phẩm (kiểm tra ràng buộc)
CREATE OR REPLACE PROCEDURE sp_delete_product (
    p_ma_sp IN NUMBER
)
IS
    v_count NUMBER;
BEGIN
    -- Kiểm tra sản phẩm đã từng bán chưa
    SELECT COUNT(*)
    INTO v_count
    FROM invoice_details
    WHERE ma_sp = p_ma_sp;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Không thể xóa sản phẩm đã phát sinh giao dịch');
    END IF;

    DELETE FROM warehouses WHERE ma_sp = p_ma_sp;
    DELETE FROM price_history WHERE ma_sp = p_ma_sp;
    DELETE FROM products WHERE id = p_ma_sp;

END;
/

--Cập nhật giá + lưu lịch sử
CREATE OR REPLACE PROCEDURE sp_update_product_price (
    p_ma_sp  IN NUMBER,
    p_gia_moi IN NUMBER
)
IS
    v_old_price NUMBER;
BEGIN
    SELECT gia_ban
    INTO v_old_price
    FROM products
    WHERE id = p_ma_sp
    FOR UPDATE;

    IF v_old_price = p_gia_moi THEN
        RETURN;
    END IF;

    UPDATE products
    SET gia_ban = p_gia_moi
    WHERE id = p_ma_sp;

    INSERT INTO price_history (ma_sp, gia_ban)
    VALUES (p_ma_sp, p_gia_moi);

END;
/
-------------------------------------------------------------
--NHÓM GIỎ HÀNG--
--Tạo giỏ hàng mới cho khách hàng
CREATE OR REPLACE PROCEDURE sp_create_cart (p_ma_kh IN NUMBER) IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM carts
    WHERE ma_kh = p_ma_kh
      AND trang_thai = 'Đang xử lý';  -- Đảm bảo khớp CHECK constraint của bảng carts

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20101, 'Khách hàng đã có giỏ hàng đang hoạt động');
    END IF;

    INSERT INTO carts (ma_kh, tong_tien, trang_thai)
    VALUES (p_ma_kh, 0, 'Đang xử lý');

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/


--Thêm sản phẩm vào giỏ

CREATE OR REPLACE PROCEDURE sp_add_to_cart (
    p_ma_gh    IN NUMBER,
    p_ma_sp    IN NUMBER,
    p_so_luong IN NUMBER
)
IS
    v_exist NUMBER;
    v_stock NUMBER;
BEGIN
    -- Kiểm tra tồn kho
    SELECT so_luong
    INTO v_stock
    FROM products
    WHERE id = p_ma_sp;

    IF p_so_luong > v_stock THEN
        RAISE_APPLICATION_ERROR(-20102, 'Số lượng vượt quá tồn kho');
    END IF;

    -- Kiểm tra sản phẩm đã có trong giỏ chưa
    SELECT COUNT(*)
    INTO v_exist
    FROM cart_details
    WHERE ma_gh = p_ma_gh
      AND ma_sp = p_ma_sp;

    IF v_exist = 0 THEN
        INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
        SELECT p_ma_gh, id, p_so_luong, gia_ban
        FROM products
        WHERE id = p_ma_sp;
    ELSE
        UPDATE cart_details
        SET so_luong = so_luong + p_so_luong
        WHERE ma_gh = p_ma_gh
          AND ma_sp = p_ma_sp;
    END IF;

    COMMIT;
END sp_add_to_cart;
/

--Cập nhật số lượng sản phẩm trong giỏ

CREATE OR REPLACE PROCEDURE sp_update_cart_item (
    p_ma_gh    IN NUMBER,
    p_ma_sp    IN NUMBER,
    p_so_luong IN NUMBER
)
IS
    v_stock NUMBER;
BEGIN
    SELECT so_luong
    INTO v_stock
    FROM products
    WHERE id = p_ma_sp;

    IF p_so_luong > v_stock THEN
        RAISE_APPLICATION_ERROR(-20103, 'Không đủ tồn kho');
    END IF;

    UPDATE cart_details
    SET so_luong = p_so_luong
    WHERE ma_gh = p_ma_gh
      AND ma_sp = p_ma_sp;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20104, 'Sản phẩm không tồn tại trong giỏ');
    END IF;

    COMMIT;
END sp_update_cart_item;
/

--Xóa sản phẩm khỏi giỏ
CREATE OR REPLACE PROCEDURE sp_remove_from_cart (
    p_ma_gh IN NUMBER,
    p_ma_sp IN NUMBER
)
IS
BEGIN
    DELETE FROM cart_details
    WHERE ma_gh = p_ma_gh
      AND ma_sp = p_ma_sp;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20105, 'Sản phẩm không tồn tại trong giỏ');
    END IF;

    COMMIT;
END sp_remove_from_cart;
/


--Cập nhật tổng tiền giỏ hàng (chuẩn nghiệp vụ)

CREATE OR REPLACE PROCEDURE sp_update_cart_total (
    p_ma_gh IN NUMBER
)
IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(so_luong * gia_ban), 0)
    INTO v_total
    FROM cart_details
    WHERE ma_gh = p_ma_gh;

    UPDATE carts
    SET tong_tien = v_total
    WHERE id = p_ma_gh;

    COMMIT;
END sp_update_cart_total;
/

--- Procedure này rất quan trọng)
---Trigger AFTER INSERT / UPDATE / DELETE cart_details sẽ gọi nó)


--Chỉ tính và trả về tổng tiền (KHÔNG UPDATE)

CREATE OR REPLACE PROCEDURE sp_calculate_cart_total (
    p_ma_gh   IN  NUMBER,
    p_tong_tt OUT NUMBER
)
IS
BEGIN
    SELECT NVL(SUM(so_luong * gia_ban), 0)
    INTO p_tong_tt
    FROM cart_details
    WHERE ma_gh = p_ma_gh;
END sp_calculate_cart_total;
/
-------------------------------------------------------------
---NHÓM HÓA ĐƠN / THANH TOÁN
--Tạo hóa đơn từ giỏ hàng
--Điều kiện:

--Giỏ hàng phải tồn tại

--Giỏ hàng chưa có hóa đơn

--Tổng tiền > 0

CREATE OR REPLACE PROCEDURE sp_create_invoice (
    p_ma_gh IN NUMBER,
    p_ma_nv IN NUMBER
)
IS
    v_ma_kh   NUMBER;
    v_total   NUMBER;
    v_count   NUMBER;
BEGIN
    -- Kiểm tra giỏ hàng tồn tại
    SELECT ma_kh, tong_tien
    INTO v_ma_kh, v_total
    FROM carts
    WHERE id = p_ma_gh;

    IF v_total <= 0 THEN
        RAISE_APPLICATION_ERROR(-20201, 'Giỏ hàng rỗng, không thể tạo hóa đơn');
    END IF;

    -- Kiểm tra đã có hóa đơn chưa
    SELECT COUNT(*)
    INTO v_count
    FROM invoices
    WHERE ma_gh = p_ma_gh;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20202, 'Giỏ hàng đã có hóa đơn');
    END IF;

    -- Tạo hóa đơn
    INSERT INTO invoices (
        ma_hd, ma_kh, ma_gh, tong_tien,
        trang_thai, phuong_thuc_tt,
        loai_hoa_don, ma_nv
    )
    VALUES (
        'HD' || TO_CHAR(SYSDATE,'YYYYMMDDHH24MISS'),
        v_ma_kh, p_ma_gh, v_total,
        'Chờ thanh toán', 'Tiền mặt',
        'Tại cửa hàng', p_ma_nv
    );

    COMMIT;
END sp_create_invoice;
/

--Cập nhật tổng tiền hóa đơn ⭐

CREATE OR REPLACE PROCEDURE sp_update_invoice_total (
    p_ma_hd IN NUMBER
)
IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(so_luong * gia_ban), 0)
    INTO v_total
    FROM invoice_details
    WHERE ma_hd = p_ma_hd;

    UPDATE invoices
    SET tong_tien = v_total
    WHERE id = p_ma_hd;

END sp_update_invoice_total;
/

--Xác nhận thanh toán
--Chỉ cho phép từ “Chờ thanh toán” → “Đã thanh toán”

--Trigger sau đó sẽ:

--Giảm tồn kho

---Đồng bộ giỏ hàng

CREATE OR REPLACE PROCEDURE sp_confirm_payment (
    p_ma_hd IN NUMBER
)
IS
    v_status VARCHAR2(20);
BEGIN
    SELECT trang_thai
    INTO v_status
    FROM invoices
    WHERE id = p_ma_hd
    FOR UPDATE;

    IF v_status <> 'Chờ thanh toán' THEN
        RAISE_APPLICATION_ERROR(-20301, 'Hóa đơn không ở trạng thái chờ thanh toán');
    END IF;

    UPDATE invoices
    SET trang_thai = 'Đã thanh toán'
    WHERE id = p_ma_hd;

    COMMIT;
END sp_confirm_payment;
/

--Hủy hóa đơn
--Chỉ hủy khi chưa thanh toán

CREATE OR REPLACE PROCEDURE sp_cancel_invoice (
    p_ma_hd IN NUMBER
)
IS
    v_status VARCHAR2(20);
BEGIN
    SELECT trang_thai
    INTO v_status
    FROM invoices
    WHERE id = p_ma_hd;

    IF v_status = 'Đã thanh toán' THEN
        RAISE_APPLICATION_ERROR(-20401, 'Không thể hủy hóa đơn đã thanh toán');
    END IF;

    DELETE FROM invoice_details
    WHERE ma_hd = p_ma_hd;

    DELETE FROM invoices
    WHERE id = p_ma_hd;

    COMMIT;
END sp_cancel_invoice;
/
SHOW ERRORS;

---------------------------------------
--NHÓM KHÁCH HÀNG
--Thêm khách hàng
--Kiểm tra trùng mã KH / email / SĐT

CREATE OR REPLACE PROCEDURE sp_add_customer (
    p_ma_kh   IN VARCHAR2,
    p_ten_kh  IN VARCHAR2,
    p_sdt     IN VARCHAR2,
    p_email   IN VARCHAR2,
    p_dia_chi IN VARCHAR2
)
IS
    v_count NUMBER;
BEGIN
    -- Kiểm tra trùng mã KH
    SELECT COUNT(*)
    INTO v_count
    FROM customers
    WHERE ma_kh = p_ma_kh;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20501, 'Mã khách hàng đã tồn tại');
    END IF;

    INSERT INTO customers (
        ma_kh, ten_kh, sdt, email, dia_chi,
        loai_kh, diem_tich_luy
    )
    VALUES (
        p_ma_kh, p_ten_kh, p_sdt, p_email, p_dia_chi,
        'Thường', 0
    );

    COMMIT;
END sp_add_customer;
/

--Cập nhật thông tin khách hàng
--Không cho update nếu KH không tồn tại

CREATE OR REPLACE PROCEDURE sp_update_customer (
    p_id      IN NUMBER,
    p_ten_kh  IN VARCHAR2,
    p_sdt     IN VARCHAR2,
    p_email   IN VARCHAR2,
    p_dia_chi IN VARCHAR2
)
IS
BEGIN
    UPDATE customers
    SET ten_kh  = p_ten_kh,
        sdt     = p_sdt,
        email   = p_email,
        dia_chi = p_dia_chi
    WHERE id = p_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20502, 'Khách hàng không tồn tại');
    END IF;

    COMMIT;
END sp_update_customer;
/

--Cập nhật điểm tích lũy ⭐
--Tự động nâng hạng KH (Thường → VIP)

CREATE OR REPLACE PROCEDURE sp_update_loyalty_point (
    p_ma_kh IN NUMBER,
    p_diem  IN NUMBER
)
IS
    v_total NUMBER;
BEGIN
    -- Cộng điểm
    UPDATE customers
    SET diem_tich_luy = NVL(diem_tich_luy, 0) + p_diem
    WHERE id = p_ma_kh;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20503, 'Khách hàng không tồn tại');
    END IF;

    -- Lấy tổng điểm
    SELECT diem_tich_luy
    INTO v_total
    FROM customers
    WHERE id = p_ma_kh;

    -- Phân loại khách hàng
    IF v_total >= 1000 THEN
        UPDATE customers
        SET loai_kh = 'VIP'
        WHERE id = p_ma_kh;
    ELSE
        UPDATE customers
        SET loai_kh = 'Thường'
        WHERE id = p_ma_kh;
    END IF;

    COMMIT;
END sp_update_loyalty_point;
/
---CÁCH TEST NHANH TRONG SQL DEVELOPER
-- Thêm KH
EXEC sp_add_customer('KH001', 'Nguyễn Văn A', '0901234567', 'a@gmail.com', 'Hà Nội');

-- Cập nhật KH
EXEC sp_update_customer(1, 'Nguyễn Văn A', '0911111111', 'a_new@gmail.com', 'TP HCM');

-- Cộng điểm
EXEC sp_update_loyalty_point(1, 500);
-------------------------------------------------------------
