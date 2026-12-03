CREATE TABLE IF NOT EXISTS sinh_vien (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ho_ten VARCHAR(100),
    mssv VARCHAR(30),
    lop VARCHAR(30),
    hoc_phan VARCHAR(100)
);

INSERT INTO sinh_vien
(ho_ten, mssv, lop, hoc_phan)
VALUES
(
    'Trần Thị Thùy',
    'K235480106070',
    'K59KTP.K01',
    'Lập trình web'
);
