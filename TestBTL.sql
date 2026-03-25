-- UC 1: Thêm sản phẩm mới
-- Role: quanly1
BEGIN
    SNEAKER_STORE.sp_add_product(
        p_ma_sp     => 'SPDEMO001',                -- Mã sản phẩm (phải unique)
        p_ten_sp    => 'Giày Nike Air Force 1 Demo',
        p_loai_sp   => 1,                          -- ID loại (từ bảng product_categories)
        p_mau_sac   => 'Trắng',
        p_kich_co   => 42,
        p_gia_ban   => 2800000,
        p_so_luong  => 80,                         -- Tồn kho ban đầu
        p_ma_vach   => '1234567890123',
        p_mo_ta     => 'Giày Nike Air Force 1 phiên bản đặc biệt, chất liệu da cao cấp.',
        p_ma_nsx    => 1                           -- ID nhà sản xuất (từ bảng manufacturers)
    );
END;
/


BEGIN
    SNEAKER_STORE.pkg_product_management.add_product(
        'SPDEMO001', 'Giày Nike Air Force 1 Demo', 1, 'Trắng', 42, 2800000, 80, 
        '1234567890123', 'Giày Nike Air Force 1 phiên bản đặc biệt, chất liệu da cao cấp.', 1
    );
END;
/

-- 1. Xem sản phẩm vừa thêm
SELECT id, ma_sp, ten_sp, gia_ban, so_luong, mo_ta 
FROM SNEAKER_STORE.products 
WHERE ma_sp = 'SPDEMO001';

-- 2. Xem tồn kho ban đầu trong kho
SELECT ma_kho, so_luong_ton 
FROM SNEAKER_STORE.warehouses 
WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SPDEMO001');

-- 3. Xem lịch sử giá (nên có 1 dòng giá ban đầu)
SELECT gia_ban, ngay_cap_nhat 
FROM SNEAKER_STORE.price_history 
WHERE ma_sp = (SELECT id FROM SNEAKER_STORE.products WHERE ma_sp = 'SPDEMO001')
ORDER BY ngay_cap_nhat DESC;