CREATE DATABASE BTBVN_Ss07;
USE BTBVN_Ss07;

-- 1. Bảng Khóa học
CREATE TABLE KhoaHoc (
    MaKH VARCHAR(10) PRIMARY KEY,
    TenKH VARCHAR(100),
    ThoiGian VARCHAR(50),
    TrangThai VARCHAR(50) -- 'Hoạt động' hoặc 'Không hoạt động'
);

-- 2. Bảng Môn học
CREATE TABLE MonHoc (
    MaMH VARCHAR(10) PRIMARY KEY,
    TenMH VARCHAR(100),
    SoTinChi INT,
    TrangThai VARCHAR(50),
    MaKH VARCHAR(10),
    FOREIGN KEY (MaKH) REFERENCES KhoaHoc(MaKH)
);

-- 3. Bảng Sinh viên
CREATE TABLE SinhVien (
    MaSV VARCHAR(10) PRIMARY KEY,
    TenSV VARCHAR(100),
    NamSinh INT,
    GioiTinh VARCHAR(10),
    SDT VARCHAR(15),
    DiaChi VARCHAR(200),
    TrangThai VARCHAR(50)
);

-- 4. Bảng Căn cước công dân
CREATE TABLE CCCD (
    MaThe VARCHAR(20) PRIMARY KEY,
    SoCCCD VARCHAR(20) UNIQUE,
    NgayCap DATE,
    NoiCap VARCHAR(100),
    MaSV VARCHAR(10) UNIQUE,
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV)
);

-- 5. Bảng Đăng ký và Kết quả
CREATE TABLE DangKy (
    MaDK INT PRIMARY KEY AUTO_INCREMENT,
    MaMH VARCHAR(10),
    MaSV VARCHAR(10),
    Diem FLOAT,
    NgayDK DATE,
    FOREIGN KEY (MaMH) REFERENCES MonHoc(MaMH),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV)
);
-- a.2a.	Thêm dữ liệu vào mỗi bảng tối thiểu 5 dữ liệu
-- 2.1 KhoaHoc
INSERT INTO KhoaHoc VALUES
('K01', 'Cong nghe thong tin', '4 nam', 'Hoat dong'),
('K02', 'Ke toan', '4 nam', 'Hoat dong'),
('K03', 'Quan tri kinh doanh', '4 nam', 'Khong hoat dong'),
('K04', 'Thiet ke do hoa', '3 nam', 'Hoat dong'),
('K05', 'Ngon ngu Anh', '4 nam', 'Hoat dong');

INSERT INTO MonHoc (MaMH, TenMH, SoTinChi, TrangThai, MaKH) 
VALUES 
('MH01', 'Toán cơ sở', 3, 'Hoạt động', 'K01'),
('MH02', 'Lập trình C', 4, 'Hoạt động', 'K01'),
('MH03', 'Cơ sở dữ liệu', 3, 'Hoạt động', 'K01'),
('MH04', 'Tin học văn phòng', 2, 'Không hoạt động', 'K01'),
('MH05', 'Kỹ năng mềm', 2, 'Hoạt động');

-- 2.3 SinhVien
INSERT INTO SinhVien VALUES
('SV001', 'Nguyen Van A', 2003, 'Nam', '0911111111', 'Ha Noi', 'Dang hoc'),
('SV002', 'Tran Thi B', 2002, 'Nu', '0922222222', 'Hai Phong', 'Dang hoc'),
('SV003', 'Le Van C', 2001, 'Nam', '0933333333', 'Nam Dinh', 'Bao luu'),
('SV004', 'Pham Thi D', 2003, 'Nu', '0944444444', 'Ha Nam', 'Tot nghiep'),
('SV005', 'Hoang Van E', 2002, 'Nam', '0955555555', 'Ninh Binh', 'Dinh chi');

-- 2.4 CCCD
INSERT INTO CCCD VALUES
('CC01', '001111111111', '2021-01-01', 'Ha Noi', 'SV001'),
('CC02', '002222222222', '2021-02-01', 'Hai Phong', 'SV002'),
('CC03', '003333333333', '2021-03-01', 'Nam Dinh', 'SV003'),
('CC04', '004444444444', '2021-04-01', 'Ha Nam', 'SV004'),
('CC05', '005555555555', '2021-05-01', 'Ninh Binh', 'SV005');

-- 2.5 DangKy
INSERT INTO DangKy (MaMH, MaSV, Diem, NgayDK)
VALUES
('MH01', 'SV001', 8.5, '2025-01-10'),
('MH02', 'SV001', 7.0, '2025-01-11'),
('MH03', 'SV002', 9.0, '2025-01-12'),
('MH01', 'SV003', 5.5, '2025-01-13'),
('MH02', 'SV004', 4.0, '2025-01-14');

-- b.3b.   Cập nhật môn học
UPDATE MonHoc 
SET TenMH = 'Toán cao cấp', SoTinChi = 3 
WHERE MaMH = 'MH01';
-- c.3c  Xóa môn học và phân tích
DELETE FROM MonHoc WHERE TrangThai = 'Không hoạt động';
-- Phân tích: 
-- Khi nào xóa được: Khi mã môn học này chưa tồn tại trong bảng DangKy.
-- Khi nào không xóa được: Khi đã có sinh viên đăng ký môn học này. Nếu xóa sẽ vi
--  phạm "Ràng buộc toàn 
-- vẹn" (Foreign Key Constraint) vì dữ liệu ở bảng DangKy đang tham chiếu đến nó.

-- 3. Các truy vấn cơ bản
-- a. Lấy thông tin sinh viên:
SELECT MaSV, TenSV, SDT, DiaChi 
FROM SinhVien;
-- b. Môn học chưa thuộc khóa học:
-- Phân tích: Lọc các bản ghi có cột MaKH là NULL.  
SELECT MaMH, TenMH, SoTinChi FROM MonHoc WHERE MaKH IS NULL;
-- c. Mã khóa học đã có môn học:
-- Phân tích: Dùng DISTINCT để tránh lặp lại mã khóa học.  
SELECT DISTINCT MaKH FROM MonHoc WHERE MaKH IS NOT NULL;
-- d. Thông tin đăng ký chi tiết:
-- Phân tích: Cần thực hiện kết nối (JOIN) giữa 4 bảng: SinhVien, DangKy, MonHoc, và 
-- CCCD để lấy đầy đủ các trường yêu cầu. Sắp xếp giảm dần theo năm sinh.  
SELECT sv.MaSV, sv.TenSV, dk.NgayDK, mh.TenMH, dk.Diem, c.SoCCCD
FROM SinhVien sv
JOIN DangKy dk ON sv.MaSV = dk.MaSV
JOIN MonHoc mh ON dk.MaMH = mh.MaMH
JOIN CCCD c ON sv.MaSV = c.MaSV
ORDER BY sv.NamSinh DESC;

-- 4. Truy vấn nâng cao
-- 4a. Tổng số lần đăng ký từng môn học
SELECT
    mh.MaMH,
    mh.TenMH,
    COUNT(dk.MaDK) AS TongDangKy
FROM MonHoc mh
LEFT JOIN DangKy dk
    ON mh.MaMH = dk.MaMH
GROUP BY mh.MaMH, mh.TenMH;
-- 4b. Thống kê số môn học từng khóa học
SELECT
    kh.MaKH,
    kh.TenKH,
    COUNT(mh.MaMH) AS SoMonHoc
FROM KhoaHoc kh
LEFT JOIN MonHoc mh
    ON kh.MaKH = mh.MaKH
GROUP BY kh.MaKH, kh.TenKH;
-- 4c. Tính điểm trung bình của sinh viên
SELECT
    sv.MaSV,
    sv.TenSV,
    AVG(dk.Diem) AS DiemTrungBinh
FROM SinhVien sv
JOIN DangKy dk
    ON sv.MaSV = dk.MaSV
GROUP BY sv.MaSV, sv.TenSV;
