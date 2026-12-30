-- CSDL website quan ly phong tap Gym
-- Cach dung: phpMyAdmin -> Import -> chon file nay.
-- Muon import lai tu dau: xoa database quan_ly_gym roi import.
-- Mat khau cua moi tai khoan mau: 123456

SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS quan_ly_gym CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE quan_ly_gym;

-- ========== TAI KHOAN VA CON NGUOI ==========
CREATE TABLE vai_tro (
    ma_vai_tro   CHAR(6)     PRIMARY KEY,
    ten_vai_tro  VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE tai_khoan (
    ma_tai_khoan   CHAR(6)      PRIMARY KEY,
    ma_vai_tro     CHAR(6)      NOT NULL,
    ten_dang_nhap  VARCHAR(50)  NOT NULL UNIQUE,
    mat_khau       VARCHAR(255) NOT NULL,              -- tao bang password_hash()
    trang_thai     TINYINT      NOT NULL DEFAULT 1,    -- 1: hoat dong, 0: khoa
    FOREIGN KEY (ma_vai_tro) REFERENCES vai_tro(ma_vai_tro)
) ENGINE=InnoDB;

CREATE TABLE hoi_vien (
    ma_hoi_vien    CHAR(6)      PRIMARY KEY,
    ma_tai_khoan   CHAR(6)      NULL UNIQUE,           -- NULL: chua co tai khoan
    ho_ten         VARCHAR(100) NOT NULL,
    so_dien_thoai  VARCHAR(15)  NOT NULL UNIQUE,
    gioi_tinh      ENUM('Nam','Nữ','Khác') NOT NULL,
    ngay_sinh      DATE         NULL,
    dia_chi        VARCHAR(255) NULL,
    ngay_tham_gia  DATE         NOT NULL,
    anh_dai_dien   VARCHAR(255) NULL,                  -- ten file anh, NULL: dung anh mac dinh
    FOREIGN KEY (ma_tai_khoan) REFERENCES tai_khoan(ma_tai_khoan)
) ENGINE=InnoDB;

CREATE TABLE nhan_vien (
    ma_nhan_vien   CHAR(6)      PRIMARY KEY,
    ma_tai_khoan   CHAR(6)      NOT NULL UNIQUE,
    ho_ten         VARCHAR(100) NOT NULL,
    so_dien_thoai  VARCHAR(15)  NOT NULL UNIQUE,
    FOREIGN KEY (ma_tai_khoan) REFERENCES tai_khoan(ma_tai_khoan)
) ENGINE=InnoDB;

CREATE TABLE huan_luyen_vien (
    ma_pt          CHAR(6)       PRIMARY KEY,
    ho_ten         VARCHAR(100)  NOT NULL,
    gioi_tinh      ENUM('Nam','Nữ','Khác') NOT NULL,
    so_dien_thoai  VARCHAR(15)   NOT NULL UNIQUE,
    chuyen_mon     VARCHAR(100)  NULL,
    phi_thang      DECIMAL(12,0) NOT NULL,
    anh_dai_dien   VARCHAR(255)  NULL,                 -- ten file anh, NULL: dung anh mac dinh
    trang_thai     TINYINT       NOT NULL DEFAULT 1    -- 1: dang lam, 0: nghi
) ENGINE=InnoDB;

-- ========== GOI TAP, DANG KY, THANH TOAN ==========
CREATE TABLE goi_tap (
    ma_goi      CHAR(6)       PRIMARY KEY,
    ten_goi     VARCHAR(100)  NOT NULL,
    so_thang    TINYINT       NOT NULL,
    gia         DECIMAL(12,0) NOT NULL,
    mo_ta       VARCHAR(255)  NULL,
    trang_thai  TINYINT       NOT NULL DEFAULT 1       -- 1: dang ban, 0: ngung
) ENGINE=InnoDB;

CREATE TABLE dang_ky (
    ma_dang_ky     CHAR(8)       PRIMARY KEY,
    ma_hoi_vien    CHAR(6)       NOT NULL,
    ma_goi         CHAR(6)       NOT NULL,
    ma_pt          CHAR(6)       NULL,                 -- NULL: khong thue PT
    ngay_dang_ky   DATE          NOT NULL,
    ngay_bat_dau   DATE          NOT NULL,
    ngay_ket_thuc  DATE          NOT NULL,             -- ngay cuoi cung con duoc tap
    gia_goi        DECIMAL(12,0) NOT NULL,             -- gia tai thoi diem dang ky
    phi_pt         DECIMAL(12,0) NOT NULL DEFAULT 0,   -- tong phi PT = phi_thang x so_thang
    trang_thai     ENUM('Hiệu lực','Đã hủy') NOT NULL DEFAULT 'Hiệu lực',  -- con han hay khong thi tinh tu ngay_ket_thuc
    FOREIGN KEY (ma_hoi_vien) REFERENCES hoi_vien(ma_hoi_vien),
    FOREIGN KEY (ma_goi) REFERENCES goi_tap(ma_goi),
    FOREIGN KEY (ma_pt) REFERENCES huan_luyen_vien(ma_pt)
) ENGINE=InnoDB;

CREATE TABLE thanh_toan (
    ma_thanh_toan    CHAR(8)       PRIMARY KEY,
    ma_dang_ky       CHAR(8)       NOT NULL UNIQUE,    -- tra du mot lan
    ma_nhan_vien     CHAR(6)       NOT NULL,
    so_tien          DECIMAL(12,0) NOT NULL,
    phuong_thuc      ENUM('Tiền mặt','Chuyển khoản') NOT NULL,
    ngay_thanh_toan  DATETIME      NOT NULL,
    FOREIGN KEY (ma_dang_ky) REFERENCES dang_ky(ma_dang_ky),
    FOREIGN KEY (ma_nhan_vien) REFERENCES nhan_vien(ma_nhan_vien)
) ENGINE=InnoDB;

-- ========== HOAT DONG TAP LUYEN ==========
CREATE TABLE check_in (
    ma_check_in    CHAR(8)  PRIMARY KEY,
    ma_hoi_vien    CHAR(6)  NOT NULL,
    ma_nhan_vien   CHAR(6)  NOT NULL,
    thoi_gian_vao  DATETIME NOT NULL,
    FOREIGN KEY (ma_hoi_vien) REFERENCES hoi_vien(ma_hoi_vien),
    FOREIGN KEY (ma_nhan_vien) REFERENCES nhan_vien(ma_nhan_vien)
) ENGINE=InnoDB;

CREATE TABLE buoi_tap (
    ma_buoi_tap   CHAR(8)      PRIMARY KEY,
    ma_dang_ky    CHAR(8)      NOT NULL,
    ngay_tap      DATE         NOT NULL,
    gio_bat_dau   TIME         NOT NULL,
    gio_ket_thuc  TIME         NOT NULL,
    trang_thai    ENUM('Đã xếp','Hoàn thành','Đã hủy') NOT NULL DEFAULT 'Đã xếp',
    ghi_chu       VARCHAR(255) NULL,
    FOREIGN KEY (ma_dang_ky) REFERENCES dang_ky(ma_dang_ky)
) ENGINE=InnoDB;

-- ========== THIET BI VA TU VAN ==========
CREATE TABLE loai_thiet_bi (
    ma_loai   CHAR(6)      PRIMARY KEY,
    ten_loai  VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE thiet_bi (
    ma_thiet_bi   CHAR(6)      PRIMARY KEY,
    ma_loai       CHAR(6)      NOT NULL,
    ten_thiet_bi  VARCHAR(100) NOT NULL,
    ngay_nhap     DATE         NOT NULL,
    tinh_trang    ENUM('Tốt','Đang bảo trì','Hỏng') NOT NULL DEFAULT 'Tốt',
    ghi_chu       VARCHAR(255) NULL,
    FOREIGN KEY (ma_loai) REFERENCES loai_thiet_bi(ma_loai)
) ENGINE=InnoDB;

CREATE TABLE yeu_cau_tu_van (
    ma_yeu_cau     CHAR(8)      PRIMARY KEY,
    ma_nhan_vien   CHAR(6)      NULL,                  -- NULL: chua ai tiep nhan
    ho_ten         VARCHAR(100) NOT NULL,
    so_dien_thoai  VARCHAR(15)  NOT NULL,
    noi_dung       TEXT         NOT NULL,
    ngay_gui       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    trang_thai     ENUM('Mới','Đang xử lý','Đã tư vấn') NOT NULL DEFAULT 'Mới',
    FOREIGN KEY (ma_nhan_vien) REFERENCES nhan_vien(ma_nhan_vien)
) ENGINE=InnoDB;

-- ========== DU LIEU MAU ==========
INSERT INTO vai_tro VALUES
('VT0001','Admin'), ('VT0002','Lễ tân'), ('VT0003','Hội viên');

INSERT INTO tai_khoan (ma_tai_khoan, ma_vai_tro, ten_dang_nhap, mat_khau) VALUES
('TK0001','VT0001','admin',  '$2y$10$6xU0EYvDtypfFWvcpVlNyuKFRyZLaKm2Mt9tQtiFFbYjO6rRezqw6'),
('TK0002','VT0002','letan',  '$2y$10$6xU0EYvDtypfFWvcpVlNyuKFRyZLaKm2Mt9tQtiFFbYjO6rRezqw6'),
('TK0003','VT0003','hoivien','$2y$10$6xU0EYvDtypfFWvcpVlNyuKFRyZLaKm2Mt9tQtiFFbYjO6rRezqw6');

INSERT INTO nhan_vien VALUES
('NV0001','TK0001','Nguyễn Quản Lý','0900000001'),
('NV0002','TK0002','Trần Lễ Tân','0900000002');

INSERT INTO hoi_vien VALUES
('HV0001','TK0003','Lê Minh Anh','0911000001','Nữ','2003-05-12','Quận 1','2026-10-01',NULL),
('HV0002',NULL,'Phạm Quốc Bảo','0911000002','Nam','1999-02-20','Quận 3','2026-11-15',NULL),
('HV0003',NULL,'Võ Thanh Chi','0911000003','Nữ','2001-09-08',NULL,'2026-09-20',NULL);

INSERT INTO huan_luyen_vien VALUES
('PT0001','Đặng Hoàng Nam','Nam','0922000001','Tăng cơ, sức mạnh',1500000,NULL,1),
('PT0002','Bùi Thu Hà','Nữ','0922000002','Giảm mỡ, thể hình nữ',1200000,NULL,1);

INSERT INTO goi_tap VALUES
('GT0001','Gói 1 tháng', 1,  500000,'Tập không giới hạn trong 1 tháng',1),
('GT0002','Gói 3 tháng', 3, 1350000,'Tiết kiệm 10%',1),
('GT0003','Gói 6 tháng', 6, 2500000,'Phù hợp tập lâu dài',1),
('GT0004','Gói 12 tháng',12,4500000,'Giá tốt nhất',1);

-- HV0001 dang tap co PT, HV0002 sap het han, HV0003 da het han
INSERT INTO dang_ky VALUES
('DK000001','HV0001','GT0002','PT0002','2026-12-01','2026-12-01','2027-02-28',1350000,3600000,'Hiệu lực'),
('DK000002','HV0002','GT0001',NULL,    '2026-12-05','2026-12-05','2027-01-04', 500000,0,'Hiệu lực'),
('DK000003','HV0003','GT0001',NULL,    '2026-09-20','2026-09-20','2026-10-19', 500000,0,'Hiệu lực');

INSERT INTO thanh_toan VALUES
('TT000001','DK000001','NV0002',4950000,'Chuyển khoản','2026-12-01 09:15:00'),
('TT000002','DK000002','NV0002', 500000,'Tiền mặt',    '2026-12-05 17:40:00'),
('TT000003','DK000003','NV0002', 500000,'Tiền mặt',    '2026-09-20 08:05:00');

INSERT INTO check_in VALUES
('CI000001','HV0001','NV0002','2026-12-28 18:02:00'),
('CI000002','HV0002','NV0002','2026-12-29 06:30:00');

INSERT INTO buoi_tap VALUES
('BT000001','DK000001','2026-12-28','18:00','19:00','Hoàn thành','Tập chân'),
('BT000002','DK000001','2027-01-04','18:00','19:00','Đã xếp',NULL);

INSERT INTO loai_thiet_bi VALUES
('LTB001','Máy cardio'), ('LTB002','Tạ tự do'), ('LTB003','Máy tập cơ');

INSERT INTO thiet_bi VALUES
('TB0001','LTB001','Máy chạy bộ số 1','2026-03-10','Tốt',NULL),
('TB0002','LTB001','Xe đạp tập số 1','2026-03-10','Đang bảo trì','Lỏng bàn đạp'),
('TB0003','LTB002','Bộ tạ đơn 2-30kg','2026-01-15','Tốt',NULL),
('TB0004','LTB003','Máy kéo xô','2026-01-15','Tốt',NULL);

INSERT INTO yeu_cau_tu_van (ma_yeu_cau, ho_ten, so_dien_thoai, noi_dung, ngay_gui) VALUES
('YC000001','Hồ Gia Huy','0933000001','Mình muốn hỏi giá gói 6 tháng kèm PT.','2026-12-29 20:11:00');
