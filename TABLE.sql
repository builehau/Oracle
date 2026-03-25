--1. LOẠI SẢN PHẨM
CREATE TABLE product_categories (
    id NUMBER PRIMARY KEY,
    ma_loai VARCHAR2(50) NOT NULL UNIQUE,
    ten_loai VARCHAR2(255) NOT NULL
);

--2. NHÀ SẢN XUẤT
CREATE TABLE manufacturers (
    id NUMBER PRIMARY KEY,
    ma_nsx VARCHAR2(50) NOT NULL UNIQUE,
    ten_nsx VARCHAR2(255) NOT NULL,
    quoc_gia VARCHAR2(100),
    lien_he VARCHAR2(255)
);

--3. KHÁCH HÀNG
CREATE TABLE customers (
    id NUMBER PRIMARY KEY,
    ma_kh VARCHAR2(50) NOT NULL UNIQUE,
    ten_kh VARCHAR2(255) NOT NULL,
    sdt VARCHAR2(15),
    email VARCHAR2(100),
    dia_chi VARCHAR2(255),
    loai_kh VARCHAR2(10) CHECK (loai_kh IN ('VIP','Thường')),
    diem_tich_luy NUMBER DEFAULT 0
);

--4. PHÂN QUYỀN
CREATE TABLE permissions (
    id NUMBER PRIMARY KEY,
    chuc_vu VARCHAR2(30) CHECK (chuc_vu IN ('Quản lý','NV Thu ngân','NV Kho','Khách hàng')),
    quyen VARCHAR2(255) NOT NULL
);

--5. NHÂN VIÊN
CREATE TABLE employees (
    id NUMBER PRIMARY KEY,
    ma_nv VARCHAR2(50) NOT NULL UNIQUE,
    ten_nv VARCHAR2(255) NOT NULL,
    ma_chuc_vu NUMBER NOT NULL,
    sdt VARCHAR2(15),
    email VARCHAR2(100),
    CONSTRAINT fk_nv_quyen FOREIGN KEY (ma_chuc_vu)
        REFERENCES permissions(id)
);

--6. SẢN PHẨM
CREATE TABLE products (
    id NUMBER PRIMARY KEY,
    ma_sp VARCHAR2(50) NOT NULL UNIQUE,
    ten_sp VARCHAR2(255) NOT NULL,
    loai_sp NUMBER NOT NULL,
    mau_sac VARCHAR2(50),
    kich_co NUMBER,
    gia_ban NUMBER NOT NULL,
    so_luong NUMBER NOT NULL,
    ma_vach VARCHAR2(100),
    mo_ta CLOB,
    ma_nsx NUMBER NOT NULL,
    CONSTRAINT fk_sp_loai FOREIGN KEY (loai_sp) REFERENCES product_categories(id),
    CONSTRAINT fk_sp_nsx FOREIGN KEY (ma_nsx) REFERENCES manufacturers(id)
);

--7. KHO HÀNG
CREATE TABLE warehouses (
    id NUMBER PRIMARY KEY,
    ma_kho VARCHAR2(50) NOT NULL,
    vi_tri_kho VARCHAR2(255),
    ma_sp NUMBER NOT NULL,
    so_luong_ton NUMBER NOT NULL,
    CONSTRAINT fk_kho_sp FOREIGN KEY (ma_sp) REFERENCES products(id)
);

--8. LỊCH SỬ GIÁ
CREATE TABLE price_history (
    id NUMBER PRIMARY KEY,
    ma_sp NUMBER NOT NULL,
    gia_ban NUMBER NOT NULL,
    ngay_cap_nhat DATE DEFAULT SYSDATE,
    CONSTRAINT fk_price_sp FOREIGN KEY (ma_sp) REFERENCES products(id)
);

--9. GIỎ HÀNG
CREATE TABLE carts (
    id NUMBER PRIMARY KEY,
    ma_kh NUMBER NOT NULL,
    tong_tien NUMBER,
    trang_thai VARCHAR2(20) CHECK (trang_thai IN ('Đang xử lý','Đã thanh toán')),
    CONSTRAINT fk_cart_kh FOREIGN KEY (ma_kh) REFERENCES customers(id)
);

--10. CHI TIẾT GIỎ HÀNG
CREATE TABLE cart_details (
    id NUMBER PRIMARY KEY,
    ma_gh NUMBER NOT NULL,
    ma_sp NUMBER NOT NULL,
    so_luong NUMBER NOT NULL,
    gia_ban NUMBER NOT NULL,
    CONSTRAINT fk_cd_cart FOREIGN KEY (ma_gh) REFERENCES carts(id),
    CONSTRAINT fk_cd_sp FOREIGN KEY (ma_sp) REFERENCES products(id)
);

--11. HÓA ĐƠN
CREATE TABLE invoices (
    id NUMBER PRIMARY KEY,
    ma_hd VARCHAR2(50) UNIQUE NOT NULL,
    ngay_lap TIMESTAMP DEFAULT SYSTIMESTAMP,
    ma_kh NUMBER NOT NULL,
    ma_gh NUMBER NOT NULL,
    tong_tien NUMBER NOT NULL,
    trang_thai VARCHAR2(20) CHECK (trang_thai IN ('Đã thanh toán','Chờ thanh toán')),
    phuong_thuc_tt VARCHAR2(20) CHECK (phuong_thuc_tt IN ('Tiền mặt','Thẻ','Chuyển khoản')),
    loai_hoa_don VARCHAR2(20) CHECK (loai_hoa_don IN ('Tại cửa hàng','Trực tuyến')),
    ma_nv NUMBER NOT NULL,
    CONSTRAINT fk_hd_kh FOREIGN KEY (ma_kh) REFERENCES customers(id),
    CONSTRAINT fk_hd_gh FOREIGN KEY (ma_gh) REFERENCES carts(id),
    CONSTRAINT fk_hd_nv FOREIGN KEY (ma_nv) REFERENCES employees(id)
);

--12. CHI TIẾT HÓA ĐƠN
CREATE TABLE invoice_details (
    id NUMBER PRIMARY KEY,
    ma_hd NUMBER NOT NULL,
    ma_sp NUMBER NOT NULL,
    so_luong NUMBER NOT NULL,
    gia_ban NUMBER NOT NULL,
    CONSTRAINT fk_cthd_hd FOREIGN KEY (ma_hd) REFERENCES invoices(id),
    CONSTRAINT fk_cthd_sp FOREIGN KEY (ma_sp) REFERENCES products(id)
);

--13. ĐĂNG NHẬP NHÂN VIÊN
CREATE TABLE employee_login (
    id NUMBER PRIMARY KEY,
    id_nv NUMBER NOT NULL,
    username VARCHAR2(100) UNIQUE NOT NULL,
    password VARCHAR2(255) NOT NULL,
    CONSTRAINT fk_login_nv FOREIGN KEY (id_nv) REFERENCES employees(id)
);
