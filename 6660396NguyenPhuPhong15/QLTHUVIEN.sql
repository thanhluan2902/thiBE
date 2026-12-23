CREATE DATABASE QLTHUVIEN
GO
USE QLTHUVIEN
GO
CREATE TABLE BANDOC
(
    MaBD varchar(10) PRIMARY KEY,
    TenBD nvarchar(50),
    DiaChi nvarchar(100),
    DienThoai varchar(15),
    SoThe varchar(10)
)
GO
INSERT INTO BANDOC VALUES
('BD01', N'Nguyễn Văn An', N'Hà Nội', '0912345678', 'T001'),
('BD02', N'Trần Thị Bình', N'Hải Phòng', '0987654321', 'T002')
GO
CREATE PROC pro_TimBD @mabd varchar(10)
AS
SELECT * FROM BANDOC WHERE MaBD = @mabd
GO
