-------------------------------------------------------------
----pkg_product_management
--PACKAGE SPEC
CREATE OR REPLACE PACKAGE pkg_product_management IS
    PROCEDURE add_product(
        p_ma_sp     VARCHAR2,
        p_ten_sp    VARCHAR2,
        p_loai_sp   NUMBER,
        p_mau_sac   VARCHAR2,
        p_kich_co   NUMBER,
        p_gia_ban   NUMBER,
        p_so_luong  NUMBER,
        p_ma_vach   VARCHAR2,
        p_mo_ta     CLOB,
        p_ma_nsx    NUMBER
    );

    PROCEDURE update_product(
        p_id        NUMBER,
        p_ten_sp    VARCHAR2,
        p_mau_sac   VARCHAR2,
        p_kich_co   NUMBER,
        p_mo_ta     CLOB
    );

    PROCEDURE update_price(
        p_ma_sp   NUMBER,
        p_gia_moi NUMBER
    );

    FUNCTION get_stock(p_ma_sp NUMBER) RETURN NUMBER;
END pkg_product_management;
/

--PACKAGE BODY
CREATE OR REPLACE PACKAGE BODY pkg_product_management IS

    PROCEDURE add_product(
        p_ma_sp     VARCHAR2,
        p_ten_sp    VARCHAR2,
        p_loai_sp   NUMBER,
        p_mau_sac   VARCHAR2,
        p_kich_co   NUMBER,
        p_gia_ban   NUMBER,
        p_so_luong  NUMBER,
        p_ma_vach   VARCHAR2,
        p_mo_ta     CLOB,
        p_ma_nsx    NUMBER
    ) IS
    BEGIN
        sp_add_product(
            p_ma_sp, p_ten_sp, p_loai_sp,
            p_mau_sac, p_kich_co,
            p_gia_ban, p_so_luong,
            p_ma_vach, p_mo_ta, p_ma_nsx
        );
    END;

    PROCEDURE update_product(
        p_id        NUMBER,
        p_ten_sp    VARCHAR2,
        p_mau_sac   VARCHAR2,
        p_kich_co   NUMBER,
        p_mo_ta     CLOB
    ) IS
    BEGIN
        sp_update_product(p_id, p_ten_sp, p_mau_sac, p_kich_co, p_mo_ta);
    END;

    PROCEDURE update_price(
        p_ma_sp   NUMBER,
        p_gia_moi NUMBER
    ) IS
    BEGIN
        UPDATE products
        SET gia_ban = p_gia_moi
        WHERE id = p_ma_sp;

        INSERT INTO price_history(ma_sp, gia_ban)
        VALUES (p_ma_sp, p_gia_moi);
    END;

    FUNCTION get_stock(p_ma_sp NUMBER) RETURN NUMBER IS
        v_stock NUMBER;
    BEGIN
        SELECT so_luong INTO v_stock
        FROM products
        WHERE id = p_ma_sp;

        RETURN v_stock;
    END;

END pkg_product_management;
/
----------------------------------------------------------------
---pkg_cart_order
--PACKAGE SPEC
CREATE OR REPLACE PACKAGE pkg_cart_order IS
    PROCEDURE create_cart(p_ma_kh NUMBER);
    PROCEDURE add_to_cart(p_ma_gh NUMBER, p_ma_sp NUMBER, p_so_luong NUMBER);
    PROCEDURE update_cart_item(p_ma_gh NUMBER, p_ma_sp NUMBER, p_so_luong NUMBER);
    PROCEDURE remove_from_cart(p_ma_gh NUMBER, p_ma_sp NUMBER);
    PROCEDURE update_cart_total(p_ma_gh NUMBER);
END pkg_cart_order;
/

--PACKAGE BODY
CREATE OR REPLACE PACKAGE BODY pkg_cart_order IS

    PROCEDURE create_cart(p_ma_kh NUMBER) IS
    BEGIN
        sp_create_cart(p_ma_kh);
    END;

    PROCEDURE add_to_cart(p_ma_gh NUMBER, p_ma_sp NUMBER, p_so_luong NUMBER) IS
    BEGIN
        sp_add_to_cart(p_ma_gh, p_ma_sp, p_so_luong);
    END;

    PROCEDURE update_cart_item(p_ma_gh NUMBER, p_ma_sp NUMBER, p_so_luong NUMBER) IS
    BEGIN
        sp_update_cart_item(p_ma_gh, p_ma_sp, p_so_luong);
    END;

    PROCEDURE remove_from_cart(p_ma_gh NUMBER, p_ma_sp NUMBER) IS
    BEGIN
        sp_remove_from_cart(p_ma_gh, p_ma_sp);
    END;

    PROCEDURE update_cart_total(p_ma_gh NUMBER) IS
    BEGIN
        sp_update_cart_total(p_ma_gh);
    END;

END pkg_cart_order;
/
--------------------------------------------
--pkg_invoice_payment
--PACKAGE SPEC
CREATE OR REPLACE PACKAGE pkg_invoice_payment IS
    PROCEDURE create_invoice(p_ma_gh NUMBER, p_ma_nv NUMBER);
    PROCEDURE update_invoice_total(p_ma_hd NUMBER);
    PROCEDURE confirm_payment(p_ma_hd NUMBER);
END pkg_invoice_payment;
/
--PACKAGE BODY
CREATE OR REPLACE PACKAGE BODY pkg_invoice_payment IS

    PROCEDURE create_invoice(p_ma_gh NUMBER, p_ma_nv NUMBER) IS
    BEGIN
        sp_create_invoice(p_ma_gh, p_ma_nv);
    END;

    PROCEDURE update_invoice_total(p_ma_hd NUMBER) IS
    BEGIN
        sp_update_invoice_total(p_ma_hd);
    END;

    PROCEDURE confirm_payment(p_ma_hd NUMBER) IS
    BEGIN
        sp_confirm_payment(p_ma_hd);
    END;

END pkg_invoice_payment;
/
------------------------------------------------------------
---pkg_cart_invoice_sync ⭐ (TRUNG TÂM)
--PACKAGE SPEC
CREATE OR REPLACE PACKAGE pkg_cart_invoice_sync IS
    PROCEDURE update_cart_total(p_ma_gh NUMBER);
    PROCEDURE update_invoice_total(p_ma_hd NUMBER);
    PROCEDURE sync_cart_to_invoice(p_ma_gh NUMBER);
    PROCEDURE reduce_product_quantity(p_ma_hd NUMBER);
END pkg_cart_invoice_sync;
/

--PACKAGE BODY
CREATE OR REPLACE PACKAGE BODY pkg_cart_invoice_sync IS

    PROCEDURE update_cart_total(p_ma_gh NUMBER) IS
    BEGIN
        sp_update_cart_total(p_ma_gh);
    END;

    PROCEDURE update_invoice_total(p_ma_hd NUMBER) IS
    BEGIN
        sp_update_invoice_total(p_ma_hd);
    END;

    PROCEDURE sync_cart_to_invoice(p_ma_gh NUMBER) IS
    BEGIN
        INSERT INTO invoice_details(ma_hd, ma_sp, so_luong, gia_ban)
        SELECT i.id, cd.ma_sp, cd.so_luong, cd.gia_ban
        FROM invoices i
        JOIN cart_details cd ON i.ma_gh = cd.ma_gh
        WHERE i.ma_gh = p_ma_gh;
    END;

    PROCEDURE reduce_product_quantity(p_ma_hd NUMBER) IS
    BEGIN
        FOR r IN (
            SELECT ma_sp, so_luong
            FROM invoice_details
            WHERE ma_hd = p_ma_hd
        ) LOOP
            UPDATE products
            SET so_luong = so_luong - r.so_luong
            WHERE id = r.ma_sp;
        END LOOP;
    END;

END pkg_cart_invoice_sync;
/
