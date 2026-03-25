
----VIEW: THÔNG TIN SẢN PHẨM ĐẦY ĐỦ
--SP + Loại + NSX + Tồn kho

CREATE OR REPLACE VIEW vw_product_full_info AS
SELECT
    p.id            AS ma_sp,
    p.ma_sp         AS ma_sp_code,
    p.ten_sp,
    c.ten_loai      AS loai_san_pham,
    m.ten_nsx       AS nha_san_xuat,
    p.gia_ban,
    NVL(w.so_luong_ton, 0) AS ton_kho
FROM products p
JOIN product_categories c ON p.loai_sp = c.id
JOIN manufacturers m ON p.ma_nsx = m.id
LEFT JOIN warehouses w ON p.id = w.ma_sp;

-- Dùng để demo danh sách sản phẩm

---VIEW: TRẠNG THÁI GIỎ HÀNG – HÓA ĐƠN
--Cart + Invoice + Trạng thái

CREATE OR REPLACE VIEW vw_cart_invoice_status AS
SELECT
    gh.id        AS ma_gio_hang,
    kh.ten_kh    AS ten_khach_hang,
    gh.trang_thai AS trang_thai_gio,
    hd.id        AS ma_hoa_don,
    hd.trang_thai AS trang_thai_hoa_don,
    hd.tong_tien
FROM carts gh
JOIN customers kh ON gh.ma_kh = kh.id
LEFT JOIN invoices hd ON gh.id = hd.ma_gh;


--Cực kỳ ăn điểm khi demo luồng mua hàng

---VIEW: CHI TIẾT HÓA ĐƠN

CREATE OR REPLACE VIEW vw_invoice_detail AS
SELECT
    hd.id        AS ma_hoa_don,
    kh.ten_kh,
    sp.ten_sp,
    ct.so_luong,
    ct.gia_ban,
    (ct.so_luong * ct.gia_ban) AS thanh_tien
FROM invoices hd
JOIN customers kh ON hd.ma_kh = kh.id
JOIN invoice_details ct ON hd.id = ct.ma_hd
JOIN products sp ON ct.ma_sp = sp.id;


--Dùng để giải thích tổng tiền hóa đơn

---VIEW: KHÁCH HÀNG VIP

CREATE OR REPLACE VIEW vw_vip_customers AS
SELECT
    kh.id,
    kh.ten_kh,
    kh.diem_tich_luy,
    SUM(hd.tong_tien) AS tong_chi_tieu
FROM customers kh
JOIN invoices hd ON kh.id = hd.ma_kh
WHERE hd.trang_thai = 'Đã thanh toán'
GROUP BY kh.id, kh.ten_kh, kh.diem_tich_luy
HAVING SUM(hd.tong_tien) >= 20000000;


---“Hệ thống hỗ trợ phân loại khách hàng VIP theo hành vi mua sắm.”

--- VIEW: DOANH THU THEO NGÀY

CREATE OR REPLACE VIEW vw_daily_revenue AS
SELECT
    TRUNC(ngay_lap) AS ngay,
    SUM(tong_tien)  AS doanh_thu
FROM invoices
WHERE trang_thai = 'Đã thanh toán'
GROUP BY TRUNC(ngay_lap)
ORDER BY ngay;


--Demo báo cáo quản trị

----VIEW: CẢNH BÁO TỒN KHO THẤP
--Tồn < 10

CREATE OR REPLACE VIEW vw_product_stock_warning AS
SELECT
    p.id,
    p.ten_sp,
    w.so_luong_ton
FROM products p
JOIN warehouses w ON p.id = w.ma_sp
WHERE w.so_luong_ton < 10;
