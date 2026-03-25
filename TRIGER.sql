------======TRIGGER SINH KHOÁ TỰ ĐỘNG======-------
--product_categories
CREATE OR REPLACE TRIGGER trg_product_categories_id
BEFORE INSERT ON product_categories
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_product_categories.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--manufacturers
CREATE OR REPLACE TRIGGER trg_manufacturers_id
BEFORE INSERT ON manufacturers
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_manufacturers.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--customers
CREATE OR REPLACE TRIGGER trg_customers_id
BEFORE INSERT ON customers
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_customers.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--permissions
CREATE OR REPLACE TRIGGER trg_permissions_id
BEFORE INSERT ON permissions
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_permissions.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--employees
CREATE OR REPLACE TRIGGER trg_employees_id
BEFORE INSERT ON employees
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_employees.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--products
CREATE OR REPLACE TRIGGER trg_products_id
BEFORE INSERT ON products
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_products.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--warehouses
CREATE OR REPLACE TRIGGER trg_warehouses_id
BEFORE INSERT ON warehouses
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_warehouses.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--price_history
CREATE OR REPLACE TRIGGER trg_price_history_id
BEFORE INSERT ON price_history
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_price_history.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--carts
CREATE OR REPLACE TRIGGER trg_carts_id
BEFORE INSERT ON carts
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_carts.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--cart_details
CREATE OR REPLACE TRIGGER trg_cart_details_id
BEFORE INSERT ON cart_details
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_cart_details.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--invoices
CREATE OR REPLACE TRIGGER trg_invoices_id
BEFORE INSERT ON invoices
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_invoices.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--invoice_details
CREATE OR REPLACE TRIGGER trg_invoice_details_id
BEFORE INSERT ON invoice_details
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_invoice_details.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/

--employee_login
CREATE OR REPLACE TRIGGER trg_employee_login_id
BEFORE INSERT ON employee_login
FOR EACH ROW
WHEN (NEW.id IS NULL)
BEGIN
    SELECT seq_employee_login.NEXTVAL
    INTO :NEW.id
    FROM dual;
END;
/
---------------------------------------------------------
---KIỂM TRA TỒN KHO (BẮT BUỘC – RẤT ĂN ĐIỂM)
--BEFORE INSERT cart_details
CREATE OR REPLACE TRIGGER before_cart_details_check_stock
BEFORE INSERT ON cart_details
FOR EACH ROW
DECLARE
    v_stock NUMBER;
BEGIN
    SELECT so_luong
    INTO v_stock
    FROM products
    WHERE id = :NEW.ma_sp;

    IF :NEW.so_luong > v_stock THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Số lượng mua vượt quá tồn kho'
        );
    END IF;
END;
/

---KHI THÊM VÀO GIỎ → TRỪ TỒN KHO (WAREHOUSE)
--AFTER INSERT cart_details
CREATE OR REPLACE TRIGGER after_cart_details_reduce_warehouse
AFTER INSERT ON cart_details
FOR EACH ROW
BEGIN
    UPDATE warehouses
    SET so_luong_ton = so_luong_ton - :NEW.so_luong
    WHERE ma_sp = :NEW.ma_sp;
END;
/


---CẬP NHẬT TỔNG TIỀN GIỎ HÀNG (CART)
--AFTER INSERT
CREATE OR REPLACE TRIGGER after_cart_details_insert
AFTER INSERT ON cart_details
FOR EACH ROW
BEGIN
    pkg_cart_order.update_cart_total(:NEW.ma_gh);
END;
/

--AFTER DELETE
CREATE OR REPLACE TRIGGER after_cart_details_delete
AFTER DELETE ON cart_details
FOR EACH ROW
BEGIN
    pkg_cart_order.update_cart_total(:OLD.ma_gh);
END;
/

--AFTER UPDATE
CREATE OR REPLACE TRIGGER after_cart_details_update
AFTER UPDATE ON cart_details
FOR EACH ROW
BEGIN
    pkg_cart_order.update_cart_total(:NEW.ma_gh);
END;
/

---ĐỒNG BỘ CART ↔ INVOICE
--AFTER INSERT cart_details → invoice_details
CREATE OR REPLACE TRIGGER after_cart_details_insert_to_invoice
AFTER INSERT ON cart_details
FOR EACH ROW
BEGIN
    INSERT INTO invoice_details(ma_hd, ma_sp, so_luong, gia_ban)
    SELECT i.id, :NEW.ma_sp, :NEW.so_luong, :NEW.gia_ban
    FROM invoices i
    WHERE i.ma_gh = :NEW.ma_gh;
END;
/

--AFTER DELETE
CREATE OR REPLACE TRIGGER after_cart_details_delete_to_invoice
AFTER DELETE ON cart_details
FOR EACH ROW
BEGIN
    DELETE FROM invoice_details
    WHERE ma_sp = :OLD.ma_sp
      AND ma_hd IN (
          SELECT id FROM invoices WHERE ma_gh = :OLD.ma_gh
      );
END;
/

--AFTER UPDATE
CREATE OR REPLACE TRIGGER after_cart_details_update_to_invoice
AFTER UPDATE ON cart_details
FOR EACH ROW
BEGIN
    UPDATE invoice_details
    SET so_luong = :NEW.so_luong
    WHERE ma_sp = :NEW.ma_sp
      AND ma_hd IN (
          SELECT id FROM invoices WHERE ma_gh = :NEW.ma_gh
      );
END;
/

---CẬP NHẬT TỔNG TIỀN HÓA ĐƠN
--TRIGGER GỌI PROCEDURE
CREATE OR REPLACE TRIGGER after_invoice_details_change
AFTER INSERT OR UPDATE OR DELETE ON invoice_details
FOR EACH ROW
DECLARE
    v_ma_hd NUMBER;
BEGIN
    v_ma_hd := NVL(:NEW.ma_hd, :OLD.ma_hd);
    sp_update_invoice_total(v_ma_hd);
END;
/

---ĐỒNG BỘ TRẠNG THÁI CART ↔ INVOICE
--AFTER UPDATE invoices.trang_thai
CREATE OR REPLACE TRIGGER after_invoice_status_update
AFTER UPDATE OF trang_thai ON invoices
FOR EACH ROW
BEGIN
    IF :OLD.trang_thai = 'Chờ thanh toán'
       AND :NEW.trang_thai = 'Đã thanh toán' THEN

        UPDATE carts
        SET trang_thai = 'Đã thanh toán'
        WHERE id = :NEW.ma_gh;
    END IF;
END;
/

---GIẢM TỒN KHO SẢN PHẨM (CHỈ KHI THANH TOÁN)
--AFTER UPDATE invoices.trang_thai
CREATE OR REPLACE TRIGGER after_invoice_update_reduce_product_quantity
AFTER UPDATE OF trang_thai ON invoices
FOR EACH ROW
BEGIN
    IF :OLD.trang_thai = 'Chờ thanh toán'
       AND :NEW.trang_thai = 'Đã thanh toán' THEN

        pkg_cart_invoice_sync.reduce_product_quantity(:NEW.id);
    END IF;
END;
/

---KHI ĐỔI GIÁ SẢN PHẨM → GHI LỊCH SỬ GIÁ
--AFTER UPDATE products.gia_ban
CREATE OR REPLACE TRIGGER after_product_price_update
AFTER UPDATE OF gia_ban ON products
FOR EACH ROW
BEGIN
    INSERT INTO price_history (
        ma_sp,
        gia_ban,
        ngay_cap_nhat
    )
    VALUES (
        :OLD.id,
        :NEW.gia_ban,
        SYSDATE
    );
END;
/

