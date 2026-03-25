--Lấy tổng tồn kho của sản phẩm
CREATE OR REPLACE FUNCTION fn_get_product_stock (
    p_ma_sp IN NUMBER
)
RETURN NUMBER
IS
    v_stock NUMBER;
BEGIN
    SELECT NVL(SUM(so_luong_ton), 0)
    INTO v_stock
    FROM warehouses
    WHERE ma_sp = p_ma_sp;

    RETURN v_stock;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
END;
/

--Dùng:

SELECT fn_get_product_stock(1) FROM dual;

--Tính tổng tiền giỏ hàng

CREATE OR REPLACE FUNCTION fn_cart_total (
    p_ma_gh IN NUMBER
)
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(so_luong * gia_ban), 0)
    INTO v_total
    FROM cart_details
    WHERE ma_gh = p_ma_gh;

    RETURN v_total;
END;
/

--Dùng:

SELECT fn_cart_total(5) FROM dual;

--Tính tổng tiền hóa đơn

CREATE OR REPLACE FUNCTION fn_invoice_total (
    p_ma_hd IN NUMBER
)
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(so_luong * gia_ban), 0)
    INTO v_total
    FROM invoice_details
    WHERE ma_hd = p_ma_hd;

    RETURN v_total;
END;
/

--Dùng:

SELECT fn_invoice_total(10) FROM dual;

-- Kiểm tra đủ tồn kho hay không
--Trả về 1 = đủ hàng, 0 = không đủ

CREATE OR REPLACE FUNCTION fn_is_product_available (
    p_ma_sp   IN NUMBER,
    p_quantity IN NUMBER
)
RETURN NUMBER
IS
    v_stock NUMBER;
BEGIN
    v_stock := fn_get_product_stock(p_ma_sp);

    IF v_stock >= p_quantity THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END;
/

--Dùng:

SELECT fn_is_product_available(3, 5) FROM dual;

--Phân loại KH VIP / Thường

CREATE OR REPLACE FUNCTION fn_customer_level (
    p_ma_kh IN NUMBER
)
RETURN VARCHAR2
IS
    v_point NUMBER;
BEGIN
    SELECT diem_tich_luy
    INTO v_point
    FROM customers
    WHERE id = p_ma_kh;

    IF v_point >= 1000 THEN
        RETURN 'VIP';
    ELSE
        RETURN 'Thường';
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Không xác định';
END;
/

--Dùng:

SELECT fn_customer_level(3) FROM dual;

---Kiểm tra giỏ hàng đã có hóa đơn chưa
--Trả về 1 = có, 0 = chưa

CREATE OR REPLACE FUNCTION fn_cart_has_invoice (
    p_ma_gh IN NUMBER
)
RETURN NUMBER
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM invoices
    WHERE ma_gh = p_ma_gh;

    IF v_count > 0 THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;
END;
/


-- Dùng:

SELECT fn_cart_has_invoice(5) FROM dual;
