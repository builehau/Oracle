-----QUAN LI-----------
-- PACKAGE
GRANT EXECUTE ON pkg_product_management TO ROLE_QUAN_LY;
GRANT EXECUTE ON pkg_cart_order TO ROLE_QUAN_LY;
GRANT EXECUTE ON pkg_invoice_payment TO ROLE_QUAN_LY;
GRANT EXECUTE ON pkg_cart_invoice_sync TO ROLE_QUAN_LY;

GRANT EXECUTE ON pkg_product_management TO SNEAKER_QL;
GRANT EXECUTE ON pkg_cart_order TO SNEAKER_QL;
GRANT EXECUTE ON pkg_invoice_payment TO SNEAKER_QL;
GRANT EXECUTE ON pkg_cart_invoice_sync TO SNEAKER_QL;

-- STORED PROCEDURE (nếu không nằm trong package)
GRANT EXECUTE ON sp_add_product TO ROLE_QUAN_LY;
GRANT EXECUTE ON sp_delete_product TO ROLE_QUAN_LY;
GRANT EXECUTE ON sp_update_product_price TO ROLE_QUAN_LY;

GRANT EXECUTE ON sp_add_product TO SNEAKER_QL;
GRANT EXECUTE ON sp_delete_product TO SNEAKER_QL;
GRANT EXECUTE ON sp_update_product TO SNEAKER_QL;
GRANT EXECUTE ON sp_update_product_price TO SNEAKER_QL;
GRANT EXECUTE ON sp_create_cart TO SNEAKER_QL;
GRANT EXECUTE ON sp_create_cart TO SNEAKER_TN;


-- VIEW (báo cáo)
GRANT SELECT ON vw_product_full_info TO ROLE_QUAN_LY;
GRANT SELECT ON vw_invoice_detail TO ROLE_QUAN_LY;
GRANT SELECT ON vw_daily_revenue TO ROLE_QUAN_LY;
GRANT SELECT ON vw_vip_customers TO ROLE_QUAN_LY;
GRANT SELECT ON vw_product_stock_warning TO ROLE_QUAN_LY;


-- GRANT SELECT cho SNEAKER_QL trên các bảng chính (để kiểm tra kết quả)
GRANT SELECT ON products TO SNEAKER_QL;
GRANT SELECT ON product_categories TO SNEAKER_QL;
GRANT SELECT ON warehouses TO SNEAKER_QL;
GRANT SELECT ON price_history TO SNEAKER_QL;
GRANT SELECT ON carts TO SNEAKER_QL;
GRANT SELECT ON cart_details TO SNEAKER_QL;
GRANT SELECT ON invoices TO SNEAKER_QL;
GRANT SELECT ON invoice_details TO SNEAKER_QL;
GRANT SELECT ON customers TO SNEAKER_QL;
GRANT SELECT ON employee_login TO SNEAKER_QL;
GRANT SELECT ON employees TO SNEAKER_QL;
GRANT SELECT ON permissions TO SNEAKER_QL;
GRANT SELECT ON products TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON product_categories TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON warehouses TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON price_history TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON carts TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON cart_details TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON invoices TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON invoice_details TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON customers TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON employee_login TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON employees TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
GRANT SELECT ON permissions TO ROLE_QUAN_LY, ROLE_THU_NGAN, ROLE_NV_KHO;
-- Lặp lại cho các bảng/view khác


--------THU NGAN-------
-- CART + ORDER
GRANT EXECUTE ON pkg_cart_order TO ROLE_THU_NGAN;
GRANT EXECUTE ON pkg_invoice_payment TO ROLE_THU_NGAN;

-- FUNCTION dùng trong SELECT
GRANT EXECUTE ON fn_cart_total TO ROLE_THU_NGAN;
GRANT EXECUTE ON fn_invoice_total TO ROLE_THU_NGAN;

-- VIEW phục vụ bán hàng
GRANT SELECT ON vw_cart_invoice_status TO ROLE_THU_NGAN;
GRANT SELECT ON vw_invoice_detail TO ROLE_THU_NGAN;
------NV KHO---------------
-- QUẢN LÝ KHO
GRANT EXECUTE ON sp_update_stock TO ROLE_NV_KHO;

-- FUNCTION kiểm tra tồn
GRANT EXECUTE ON fn_get_product_stock TO ROLE_NV_KHO;

-- VIEW kho
GRANT SELECT ON vw_product_full_info TO ROLE_NV_KHO;
GRANT SELECT ON vw_product_stock_warning TO ROLE_NV_KHO;
--------

GRANT EXECUTE ON sp_create_cart TO SNEAKER_QL;  -- Hoặc user test của bạn
GRANT EXECUTE ON pkg_cart_order TO SNEAKER_QL;
GRANT EXECUTE ON sp_create_cart TO SNEAKER_TN;  -- Hoặc user test của bạn
GRANT EXECUTE ON pkg_cart_order TO SNEAKER_TN;