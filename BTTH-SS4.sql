CREATE DATABASE QuanLyNhanSu;
USE QuanLyNhanSu;


CREATE TABLE PhongBan (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ten_phong_ban VARCHAR(50) NOT NULL
);

CREATE TABLE NhanVien (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ho_ten VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    ngay_vao_lam DATE,
    phong_ban_id INT
);


ALTER TABLE NhanVien
ADD CONSTRAINT fk_phongban
FOREIGN KEY (phong_ban_id)
REFERENCES PhongBan(id);

INSERT INTO PhongBan (ten_phong_ban)
VALUES ('Nhân sự'), ('Kế toán'), ('IT');


INSERT INTO NhanVien (ho_ten, email, ngay_vao_lam, phong_ban_id)
VALUES
('Nguyễn Văn Hoàng', 'hoang.nv@email.com', '2023-08-01', 3),
('Trần Thị Mai', 'mai.tt@email.com', '2023-09-15', 2);


SELECT * FROM NhanVien nv
JOIN PhongBan pb ON nv.phong_ban_id = pb.id
WHERE pb.ten_phong_ban = 'IT';

SET SQL_SAFE_UPDATES = 0;
UPDATE NhanVien
SET phong_ban_id = (SELECT id FROM PhongBan WHERE ten_phong_ban = 'Nhân sự')
WHERE ho_ten = 'Trần Văn An';
SET SQL_SAFE_UPDATES = 1;

DELETE FROM NhanVien
WHERE ho_ten = 'Lê Thị Bích';
DELETE FROM NhanVien
WHERE ID = 6;
DELETE FROM NhanVien
WHERE ID = 5;