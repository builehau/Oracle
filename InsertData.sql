--1. PRODUCT_CATEGORIES
INSERT INTO product_categories (ma_loai, ten_loai) VALUES ('SP001', 'High-top');
INSERT INTO product_categories (ma_loai, ten_loai) VALUES ('SP002', 'Mid-top');
INSERT INTO product_categories (ma_loai, ten_loai) VALUES ('SP003', 'Low-top');
INSERT INTO product_categories (ma_loai, ten_loai) VALUES ('SP004', 'Slip-on');
--2. MANUFACTURERS
INSERT INTO manufacturers (ma_nsx, ten_nsx, quoc_gia, lien_he)
VALUES ('NSX001', 'Nike', 'USA', 'nike_contact@example.com');

INSERT INTO manufacturers (ma_nsx, ten_nsx, quoc_gia, lien_he)
VALUES ('NSX002', 'Adidas', 'Germany', 'adidas_contact@example.com');

INSERT INTO manufacturers (ma_nsx, ten_nsx, quoc_gia, lien_he)
VALUES ('NSX003', 'Puma', 'Germany', 'puma_contact@example.com');

INSERT INTO manufacturers (ma_nsx, ten_nsx, quoc_gia, lien_he)
VALUES ('NSX004', 'Vans', 'USA', 'vans_contact@example.com');

INSERT INTO manufacturers (ma_nsx, ten_nsx, quoc_gia, lien_he)
VALUES ('NSX005', 'Bitis', 'Vietnam', 'bitis_contact@example.com');

INSERT INTO manufacturers (ma_nsx, ten_nsx, quoc_gia, lien_he)
VALUES ('NSX006', 'Converse', 'USA', 'converse_contact@example.com');

--3. CUSTOMERS
INSERT INTO customers (ma_kh, ten_kh, sdt, email, dia_chi, loai_kh, diem_tich_luy)
VALUES ('KH001', 'Nguyễn Văn Minh', '0912345678', 'minhnguyen@example.com', 'Hà Nội', 'VIP', 1000);

INSERT INTO customers (ma_kh, ten_kh, sdt, email, dia_chi, loai_kh, diem_tich_luy)
VALUES ('KH002', 'Trần Thị Huyền', '0987654321', 'huyentran@example.com', 'TP. Hồ Chí Minh', 'Thường', 200);

INSERT INTO customers (ma_kh, ten_kh, sdt, email, dia_chi, loai_kh, diem_tich_luy)
VALUES ('KH003', 'Lê Văn Hùng', '0934567890', 'hunglv@example.com', 'Đà Nẵng', 'VIP', 1500);

INSERT INTO customers (ma_kh, ten_kh, sdt, email, dia_chi, loai_kh, diem_tich_luy)
VALUES ('KH004', 'Phạm Hoàng Lan', '0976543210', 'lanph@example.com', 'Hải Phòng', 'Thường', 300);

INSERT INTO customers (ma_kh, ten_kh, sdt, email, dia_chi, loai_kh, diem_tich_luy)
VALUES ('KH005', 'Đặng Thị Hoa', '0901234567', 'hoadt@example.com', 'Huế', 'VIP', 2000);

INSERT INTO customers (ma_kh, ten_kh, sdt, email, dia_chi, loai_kh, diem_tich_luy)
VALUES ('KH006', 'Ngô Văn Kiên', '0962345678', 'kienngo@example.com', 'Cần Thơ', 'Thường', 100);

--4. PERMISSIONS
INSERT INTO permissions (chuc_vu, quyen)
VALUES ('Quản lý', 'Toàn quyền');

INSERT INTO permissions (chuc_vu, quyen)
VALUES ('NV Thu ngân', 'Chỉ xem, Tạo hóa đơn');

INSERT INTO permissions (chuc_vu, quyen)
VALUES ('NV Kho', 'Chỉ xem, Chỉnh sửa kho');

INSERT INTO permissions (chuc_vu, quyen)
VALUES ('Khách hàng', 'Chỉ xem, Mua giày');

--5. EMPLOYEES
INSERT INTO employees (ma_nv, ten_nv, ma_chuc_vu, sdt, email)
VALUES ('NV001', 'Bùi Lê Hậu', 1, '012345678', 'hau@example.com');

INSERT INTO employees (ma_nv, ten_nv, ma_chuc_vu, sdt, email)
VALUES ('NV002', 'Phạm Văn Toàn', 2, '0902345678', 'toan@example.com');

INSERT INTO employees (ma_nv, ten_nv, ma_chuc_vu, sdt, email)
VALUES ('NV003', 'Trần Minh Phong', 2, '0903456789', 'phong@example.com');

INSERT INTO employees (ma_nv, ten_nv, ma_chuc_vu, sdt, email)
VALUES ('NV004', 'Đặng Quốc Hùng', 3, '0904567890', 'quochung@example.com');

INSERT INTO employees (ma_nv, ten_nv, ma_chuc_vu, sdt, email)
VALUES ('NV005', 'Lê Thị Nhàn', 3, '0905678901', 'nhan@example.com');

INSERT INTO employees (ma_nv, ten_nv, ma_chuc_vu, sdt, email)
VALUES ('NV006', 'Lê Thị Lý', 4, '012345678', 'ly@example.com');


--6. PRODUCTS
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP001', 'Giày thể thao Air Max', 1, 'Đen', 42, 3500000, 50, '1234567890123', 'Giày thể thao cao cấp, nhẹ, bền.', 1);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP002','Giày cao gót Elegance',2,'Đỏ',38,1200000,30,'1234567890124','Giày cao gót',2);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP003','Giày lười Casual',3,'Nâu',41,900000,20,'1234567890125','Giày lười',3);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP004','Giày tây Classic',4,'Đen',40,1500000,10,'1234567890126','Giày tây',4);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP005','Giày sandal Summer',3,'Trắng',39,800000,25,'1234567890127','Giày sandal',5);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP006', 'Giày thể thao Bitis Hunter', 1, 'Xanh', 42, 1000000, 100, '1234567890128', 'Giày thể thao phù hợp giới trẻ.', 5);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP007', 'Giày thể thao Nike Air Zoom', 1, 'Xám', 43, 3800000, 150, '1234567890130', 'Giày thể thao Nike thiết kế hiện đại.', 1);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP008', 'Giày cao gót Fendi', 2, 'Vàng', 37, 2500000, 90, '1234567890131', 'Giày cao gót Fendi sang trọng, kiểu dáng thanh lịch.', 2);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP009', 'Giày lười Adidas', 3, 'Trắng', 40, 1500000, 60, '1234567890132', 'Giày lười Adidas thể thao nhẹ nhàng, thoải mái.', 3);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP010', 'Giày tây Louis Vuitton', 4, 'Nâu', 42, 5000000, 40, '1234567890133', 'Giày tây Louis Vuitton chính hãng, chất liệu cao cấp.', 4);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP011', 'Giày sandal Gucci', 4, 'Đen', 41, 2200000, 80, '1234567890134', 'Giày sandal Gucci thời thượng, phù hợp mọi dịp.', 5);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP012', 'Giày thể thao New Balance', 1, 'Cam', 44, 2700000, 120, '1234567890135', 'Giày thể thao New Balance phong cách thể thao, bền bỉ.', 5);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP013', 'Giày thể thao Puma RS-X', 1, 'Hồng', 39, 3400000, 130, '1234567890136', 'Giày thể thao Puma RS-X phong cách thể thao cá tính.', 3);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP014', 'Giày cao gót Stuart Weitzman', 2, 'Trắng', 36, 2800000, 110, '1234567890137', 'Giày cao gót Stuart Weitzman sang trọng, tinh tế.', 2);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP015', 'Giày lười Timberland', 3, 'Nâu', 43, 1700000, 85, '1234567890138', 'Giày lười Timberland phong cách trẻ trung, năng động.', 4);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP016', 'Giày tây Clarks', 2, 'Be', 44, 2000000, 75, '1234567890139', 'Giày tây Clarks lịch lãm, phù hợp công sở.', 1);
INSERT INTO products (ma_sp, ten_sp, loai_sp, mau_sac, kich_co, gia_ban, so_luong, ma_vach, mo_ta, ma_nsx)
VALUES ('SP017', 'Giày sandal Birkenstock', 1, 'Nâu', 42, 1500000, 110, '1234567890140', 'Giày sandal Birkenstock thoải mái cho mùa hè.', 6);
--7. WAREHOUSES
INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES ('KHO001', 'Hà Nội', 1, 30);

INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES ('KHO002', 'TP. Hồ Chí Minh', 1, 20);
INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES ('KHO001', 'Hà Nội', 2, 15);
INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES('KHO002', 'TP. Hồ Chí Minh', 2, 15);
INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES('KHO001', 'Hà Nội', 3, 10);
INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES('KHO002', 'TP. Hồ Chí Minh', 3, 10);
INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES('KHO001', 'Hà Nội', 4, 5);
INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES('KHO002', 'TP. Hồ Chí Minh', 4, 5);
INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES('KHO001', 'Hà Nội', 5, 12);
INSERT INTO warehouses (ma_kho, vi_tri_kho, ma_sp, so_luong_ton)
VALUES('KHO002', 'TP. Hồ Chí Minh', 5, 13);

--8. CARTS
INSERT INTO carts (ma_kh, tong_tien, trang_thai)
VALUES (1, 3500000, 'Đang xử lý');

INSERT INTO carts (ma_kh, tong_tien, trang_thai)
VALUES (2, 1200000, 'Đang xử lý');

INSERT INTO carts (ma_kh, tong_tien, trang_thai)
VALUES (3, 1500000, 'Đã thanh toán');
INSERT INTO carts (ma_kh, tong_tien, trang_thai)
VALUES (4, 1200000, 'Đang xử lý');
INSERT INTO carts (ma_kh, tong_tien, trang_thai)
VALUES (5, 5000000, 'Đang xử lý');
INSERT INTO carts (ma_kh, tong_tien, trang_thai)
VALUES (6, 2500000, 'Đã thanh toán');
INSERT INTO carts (ma_kh, tong_tien, trang_thai)
VALUES (1, 4000000, 'Đang xử lý');
INSERT INTO carts (ma_kh, tong_tien, trang_thai)
VALUES (2, 1600000, 'Đang xử lý');
INSERT INTO carts (ma_kh, tong_tien, trang_thai)
VALUES (3, 3000000, 'Đã thanh toán');
--9. CART_DETAILS
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (1, 1, 1, 3500000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (2, 2, 1, 1200000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (3, 3, 1, 1500000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (4, 4, 1, 1500000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (5, 5, 2, 1600000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (6, 6, 1, 800000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (1, 7, 1, 3800000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (2, 8, 1, 2500000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (3, 9, 1, 1500000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (4, 10, 1, 5000000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (5, 11, 1, 2200000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (6, 12, 1, 2700000);
INSERT INTO cart_details (ma_gh, ma_sp, so_luong, gia_ban)
VALUES (1, 13, 1, 3400000);
--10. INVOICES (QUAN TRỌNG – TIMESTAMP)
INSERT INTO invoices
(ma_hd, ngay_lap, ma_kh, ma_gh, tong_tien, trang_thai, phuong_thuc_tt, loai_hoa_don, ma_nv)
VALUES('HD001', TO_TIMESTAMP('2024-11-20 10:30:00','YYYY-MM-DD HH24:MI:SS'),1, 1, 7000000, 'Đã thanh toán', 'Tiền mặt', 'Tại cửa hàng', 1);
INSERT INTO invoices
(ma_hd, ngay_lap, ma_kh, ma_gh, tong_tien, trang_thai, phuong_thuc_tt, loai_hoa_don, ma_nv)
VALUES('HD002', TO_TIMESTAMP('2024-11-21 14:00:00','YYYY-MM-DD HH24:MI:SS'), 2, 2, 1200000, 'Đã thanh toán', 'Thẻ', 'Trực tuyến', 4);
INSERT INTO invoices
(ma_hd, ngay_lap, ma_kh, ma_gh, tong_tien, trang_thai, phuong_thuc_tt, loai_hoa_don, ma_nv)
VALUES('HD003', TO_TIMESTAMP('2024-11-22 16:00:00','YYYY-MM-DD HH24:MI:SS'), 3, 3, 1500000, 'Chờ thanh toán', 'Chuyển khoản', 'Tại cửa hàng', 1);
INSERT INTO invoices
(ma_hd, ngay_lap, ma_kh, ma_gh, tong_tien, trang_thai, phuong_thuc_tt, loai_hoa_don, ma_nv)
VALUES('HD004', TO_TIMESTAMP('2024-11-23 12:00:00','YYYY-MM-DD HH24:MI:SS'), 4, 4, 1200000, 'Đã thanh toán', 'Chuyển khoản', 'Tại cửa hàng', 5);
INSERT INTO invoices
(ma_hd, ngay_lap, ma_kh, ma_gh, tong_tien, trang_thai, phuong_thuc_tt, loai_hoa_don, ma_nv)
VALUES('HD005', TO_TIMESTAMP('2024-11-24 14:30:00','YYYY-MM-DD HH24:MI:SS'), 5, 5, 5000000, 'Chờ thanh toán', 'Tiền mặt', 'Trực tuyến', 4);
INSERT INTO invoices
(ma_hd, ngay_lap, ma_kh, ma_gh, tong_tien, trang_thai, phuong_thuc_tt, loai_hoa_don, ma_nv)
VALUES('HD006', TO_TIMESTAMP('2024-11-25 16:00:00','YYYY-MM-DD HH24:MI:SS'), 6, 6, 2500000, 'Đã thanh toán', 'Thẻ', 'Tại cửa hàng', 1);
INSERT INTO invoices
(ma_hd, ngay_lap, ma_kh, ma_gh, tong_tien, trang_thai, phuong_thuc_tt, loai_hoa_don, ma_nv)
VALUES('HD007', TO_TIMESTAMP('2024-11-26 10:00:00','YYYY-MM-DD HH24:MI:SS'), 1, 1, 4000000, 'Chờ thanh toán', 'Tiền mặt', 'Tại cửa hàng', 5);
INSERT INTO invoices
(ma_hd, ngay_lap, ma_kh, ma_gh, tong_tien, trang_thai, phuong_thuc_tt, loai_hoa_don, ma_nv)
VALUES('HD008', TO_TIMESTAMP('2024-11-27 09:30:00','YYYY-MM-DD HH24:MI:SS'), 2, 2, 1600000, 'Chờ thanh toán', 'Chuyển khoản', 'Trực tuyến', 4);
INSERT INTO invoices
(ma_hd, ngay_lap, ma_kh, ma_gh, tong_tien, trang_thai, phuong_thuc_tt, loai_hoa_don, ma_nv)
VALUES('HD009', TO_TIMESTAMP('2024-11-27 15:00:00','YYYY-MM-DD HH24:MI:SS'), 3, 3, 3000000, 'Đã thanh toán', 'Thẻ', 'Tại cửa hàng', 1);
--11. INVOICE_DETAILS
INSERT INTO invoice_details (ma_hd, ma_sp, so_luong, gia_ban)
VALUES (1, 1, 2, 3500000);
INSERT INTO invoice_details (ma_hd, ma_sp, so_luong, gia_ban)
VALUES(2, 2, 1, 1200000);
INSERT INTO invoice_details (ma_hd, ma_sp, so_luong, gia_ban)
VALUES(3, 3, 1, 1500000);
INSERT INTO invoice_details (ma_hd, ma_sp, so_luong, gia_ban)
VALUES(4, 4, 1, 1500000);
INSERT INTO invoice_details (ma_hd, ma_sp, so_luong, gia_ban)
VALUES(5, 5, 2, 1600000);
INSERT INTO invoice_details (ma_hd, ma_sp, so_luong, gia_ban)
VALUES(6, 6, 1, 800000);
INSERT INTO invoice_details (ma_hd, ma_sp, so_luong, gia_ban)
VALUES(7, 7, 1, 3800000);
INSERT INTO invoice_details (ma_hd, ma_sp, so_luong, gia_ban)
VALUES(8, 8, 1, 2500000);
INSERT INTO invoice_details (ma_hd, ma_sp, so_luong, gia_ban)
VALUES(9, 9, 1, 1500000);
--12. EMPLOYEE_LOGIN


INSERT INTO employee_login (id_nv, username, password)
VALUES (1, 'hau123', 'hau123');

INSERT INTO employee_login (id_nv, username, password)
VALUES (2, 'toan456', 'toan456');

INSERT INTO employee_login (id_nv, username, password)
VALUES (3, 'phong789', 'phong789');

INSERT INTO employee_login (id_nv, username, password)
VALUES (4, 'quochung101', 'quochung101');

INSERT INTO employee_login (id_nv, username, password)
VALUES (5, 'nhan102', 'nhan102');

INSERT INTO employee_login (id_nv, username, password)
VALUES (6, 'ly102', 'ly102');






