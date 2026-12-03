## Họ và tên: Trần Thị Thùy
## Lớp: K59KTP.K01
## MSSV: K235480106070

# BÀI TẬP LỚN LẬP TRÌNH WEB

## BÀI TẬP SỐ 1
### 1. Yêu cầu bài tập
- Xây dựng hạ tầng máy chủ và triển khai đa tên miền (Multi-domain Hosting)
- Thiết lập môi trường hệ điều hành: Khởi tạo môi trường ảo hóa Linux OS (lựa chọn một trong các nền tảng: Hyper-V, VirtualBox, VMware hoặc WSL).
- Cài đặt công cụ điều phối container: Cài đặt và cấu hình hoàn chỉnh Docker cùng Docker Compose trên hệ điều hành vừa thiết lập.
- Triển khai hệ thống dịch vụ (Microservices): Sử dụng docker-compose.yml để khởi chạy đồng thời các dịch vụ: nginx, nodered, mariadb, phpmyadmin và cloudflared (yêu cầu sử dụng tên miền thực tế).
- Cấu hình Web Server (Reverse Proxy / Virtual Host): Cấu hình Nginx để vận hành độc lập 02 website tĩnh hoặc động tương ứng với 02 tên miền (hoặc tên miền phụ) khác nhau.

### 2.Đăng ký một tên miền xịn
Sử dụng CCCD để đang ký tên miền trên mắt bão
<img width="1920" height="1080" alt="Screenshot 2026-12-03 114912" src="https://github.com/user-attachments/assets/bf2c710f-0ab5-4d75-be46-475013594d53" />
### 3.Bài làm
* Thiết lập môi trường hệ điều hành 
- Khởi tạo môi trường ảo hóa Linux OS sử dụng nền tảng: WSL
 Sau khi đã cài đặt WLS và Ubutu
<img width="1920" height="1080" alt="Screenshot 2026-12-03 120545" src="https://github.com/user-attachments/assets/9204c265-504f-446a-a5c2-ff7f78c50bac" />

- Cài đặt công cụ điều phối container:
Cài đặt và cấu hình hoàn chỉnh Docker cùng Docker Compose trên hệ điều hành vừa thiết lập.
  + Sau khi tải docker desktop
<img width="755" height="425" alt="image" src="https://github.com/user-attachments/assets/9cb92e12-c107-43f6-85d8-d0a8c668dd30" />

Bật tích hợp WSL trên docker desktop
<img width="1920" height="1080" alt="Screenshot 2026-12-03 123001" src="https://github.com/user-attachments/assets/684e3b8e-0bd1-4ec6-b56f-31d1a8215245" />

Kiểm tra Docker:
<img width="1920" height="1080" alt="Screenshot 2026-12-03 123159" src="https://github.com/user-attachments/assets/15a26ee2-6ee2-4ec4-9327-67b9c3e43d64" />


Tạo thư mục dự án: BTL_Web_TranThiThuy
<img width="1920" height="1080" alt="Screenshot 2026-12-03 124337" src="https://github.com/user-attachments/assets/33da02c1-9312-4cc4-b516-f1e33cfd4211" />


Sau khi tạo thư mục dự án xong ta tạo thêm các thư mục khác
<img width="1920" height="1080" alt="Screenshot 2026-12-03 124637" src="https://github.com/user-attachments/assets/56702203-71d3-4bea-b536-d0fac53f5b1f" />


Kiểm tra sau khi tạo xong
<img width="1920" height="1080" alt="Screenshot 2026-12-03 124902" src="https://github.com/user-attachments/assets/e5a99d5e-bc0a-4b34-a925-851e17a0d963" />


* Xây dựng website thứ nhất
Tạo tệp website1/index.html
<img width="1920" height="1080" alt="Screenshot 2026-12-03 125552" src="https://github.com/user-attachments/assets/b99bee4b-ce19-4be7-b555-b72ccc07208b" />



Code:

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giới thiệu sinh viên - Trần Thị Thùy</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #eef3f8;
            color: #263445;
        }

        header {
            background: #145da0;
            color: white;
            padding: 30px 15px;
            text-align: center;
        }

        main {
            max-width: 750px;
            margin: 45px auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px #00000015;
        }

        h2 {
            color: #145da0;
        }

        .info {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }

        footer {
            text-align: center;
            background: #145da0;
            color: white;
            padding: 20px;
        }
    </style>
</head>

<body>

<header>
    <h1>WEBSITE GIỚI THIỆU SINH VIÊN</h1>
    <p>Học phần: Lập trình web</p>
</header>

<main>
    <h2>Thông tin cá nhân</h2>

    <div class="info">
        <b>Họ và tên:</b> Trần Thị Thùy
    </div>

    <div class="info">
        <b>Mã sinh viên:</b> K235480106070
    </div>

    <div class="info">
        <b>Lớp:</b> K59KTP.K01
    </div>

    <div class="info">
        <b>Học phần:</b> Lập trình web
    </div>

    <h2>Giới thiệu</h2>
    <p>
        Xin chào! Tôi là Trần Thị Thùy,
        sinh viên lớp K59KTP.K01.
        Đây là website được xây dựng trong
        bài tập lớn học phần Lập trình web.
    </p>
</main>

<footer>
    Bài tập lớn - Lập trình web
    <br>
    © 2026 Trần Thị Thùy
</footer>

</body>
</html>

* Xây dựng website thứ hai
Tạo tệp website2/index.html
<img width="1920" height="1080" alt="Screenshot 2026-12-03 125857" src="https://github.com/user-attachments/assets/8834ee85-d915-4639-a0ff-aaa1229f7ab8" />
<img width="1920" height="1080" alt="Screenshot 2026-12-03 125932" src="https://github.com/user-attachments/assets/6d93b393-2f94-4cc6-bdc1-54f7e6521efc" />

Code: 

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Không gian học tập - Trần Thị Thùy</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f0ff;
            color: #352653;
        }

        header {
            background: #6439a5;
            color: white;
            text-align: center;
            padding: 35px 15px;
        }

        .container {
            max-width: 800px;
            margin: 40px auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
        }

        .card {
            background: #eee7fa;
            padding: 20px;
            margin: 15px 0;
            border-radius: 10px;
        }

        footer {
            background: #6439a5;
            color: white;
            padding: 20px;
            text-align: center;
        }
    </style>
</head>

<body>

<header>
    <h1>KHÔNG GIAN HỌC TẬP</h1>
    <p>Website số 2 - Lập trình web</p>
</header>

<div class="container">

    <h2>Thông tin sinh viên thực hiện</h2>

    <div class="card">
        <p><b>Họ và tên:</b> Trần Thị Thùy</p>
        <p><b>MSSV:</b> K235480106070</p>
        <p><b>Lớp:</b> K59KTP.K01</p>
        <p><b>Học phần:</b> Lập trình web</p>
    </div>

    <h2>Nội dung học tập</h2>

    <div class="card">
        <h3>HTML</h3>
        <p>Xây dựng cấu trúc website.</p>
    </div>

    <div class="card">
        <h3>CSS</h3>
        <p>Thiết kế giao diện và bố cục.</p>
    </div>

    <div class="card">
        <h3>JavaScript</h3>
        <p>Xây dựng các chức năng tương tác.</p>
    </div>

</div>

<footer>
    Trần Thị Thùy - K235480106070
    <br>
    Học phần Lập trình web
</footer>

</body>
</html>



* Cấu hình Cấu hình Nginx
Nginx sẽ tiếp nhận yêu cầu HTTP từ Cloudflare Tunnel và tự động xác định website dựa vào tên miền người dùng truy cập.

Tạo tệp nginx.conf

<img width="1920" height="1080" alt="Screenshot 2026-12-03 130405" src="https://github.com/user-attachments/assets/08ad580e-7a98-4e57-864d-e2be90e900d5" />


Giải thích:

Cấu hình	 | Ý nghĩa

listen 80	| Lắng nghe cổng HTTP 80

server_name | 	Xác định tên miền

root	| Xác định thư mục website

index	| Trang mặc định

try_files  |	Kiểm tra tệp được yêu cầu

default_server |	Xử lý hostname không hợp lệ

Nginx không cần tạo hai container riêng. Một container Nginx có thể phục vụ nhiều website thông qua các Virtual Host khác nhau.
Code:
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;

    default_type application/octet-stream;

    sendfile on;

    # WEBSITE 1
    server {
        listen 80;
        server_name thuyf.id.vn www.thuyf.id.vn;

        root /usr/share/nginx/html/website1;
        index index.html;

        location / {
            try_files $uri $uri/ =404;
        }
    }

    # WEBSITE 2
    server {
        listen 80;
        server_name iot.thuyf.id.vn;

        root /usr/share/nginx/html/website2;
        index index.html;

        location / {
            try_files $uri $uri/ =404;
        }
    }

    # Chặn hostname không được khai báo
    server {
        listen 80 default_server;
        server_name _;

        return 444;
    }
}

* Tạo một file để Docker khởi chạy đồng thời cả 5 dịch vụ.
Thư mục gốc: docker-compose.yml
<img width="1920" height="1080" alt="Screenshot 2026-12-03 131230" src="https://github.com/user-attachments/assets/0333da9a-2198-4232-8719-c02923a7955e" />


Giải thích:

Dịch vụ	Chức năng

Nginx	Phục vụ hai website và phân luồng tên miền

Node-RED	Xây dựng luồng xử lý và ứng dụng trực quan

MariaDB	Lưu trữ dữ liệu

phpMyAdmin	Quản lý cơ sở dữ liệu bằng giao diện web

cloudflared	Kết nối máy chủ với Cloudflare Tunnel

Code:

name: btl_web_tranthithuy

services:

  # 1. NGINX WEB SERVER
  nginx:
    image: nginx:alpine
    container_name: thuy_nginx
    restart: unless-stopped

    ports:
      - "127.0.0.1:8081:80"

    volumes:
      - ./nginx/nginx.conf:/etc/nginx/nginx.conf:ro
      - ./website1:/usr/share/nginx/html/website1:ro
      - ./website2:/usr/share/nginx/html/website2:ro

    networks:
      - web_network

  # 2. NODE-RED
  nodered:
    image: nodered/node-red:latest
    container_name: thuy_nodered
    restart: unless-stopped

    ports:
      - "127.0.0.1:1880:1880"

    environment:
      - TZ=Asia/Ho_Chi_Minh

    volumes:
      - nodered_data:/data

    networks:
      - web_network

  # 3. MARIADB
  mariadb:
    image: mariadb:11
    container_name: thuy_mariadb
    restart: unless-stopped

    environment:
      MARIADB_ROOT_PASSWORD: ${DB_ROOT_PASSWORD}
      MARIADB_DATABASE: thuy_database
      MARIADB_USER: thuy_user
      MARIADB_PASSWORD: ${DB_PASSWORD}

    volumes:
      - mariadb_data:/var/lib/mysql
      - ./database/init.sql:/docker-entrypoint-initdb.d/init.sql:ro

    networks:
      - web_network

    healthcheck:
      test: ["CMD", "healthcheck.sh", "--connect", "--innodb_initialized"]
      interval: 10s
      timeout: 5s
      retries: 5

  # 4. PHPMYADMIN
  phpmyadmin:
    image: phpmyadmin:latest
    container_name: thuy_phpmyadmin
    restart: unless-stopped

    ports:
      - "127.0.0.1:8080:80"

    environment:
      PMA_HOST: mariadb
      PMA_PORT: 3306
      UPLOAD_LIMIT: 64M

    depends_on:
      mariadb:
        condition: service_healthy

    networks:
      - web_network

  # 5. CLOUDFLARED
  cloudflared:
    image: cloudflare/cloudflared:latest
    container_name: thuy_cloudflared
    restart: unless-stopped

    command: tunnel --no-autoupdate run --token ${TUNNEL_TOKEN}

    depends_on:
      - nginx

    networks:
      - web_network

# VOLUME LUU DU LIEU
volumes:
  mariadb_data:
  nodered_data:

# NETWORK
networks:
  web_network:
    driver: bridge

* Tạo file cấu hình biến môi trường
Tạo file .env
DB_ROOT_PASSWORD=Tranthuyf2005
DB_PASSWORD=Tranthuyf2005
TUNNEL_TOKEN=

<img width="1920" height="1080" alt="Screenshot 2026-12-03 131802" src="https://github.com/user-attachments/assets/4b2cb2e1-2555-49b3-bcd2-7deaee52f53a" />

Ở thời điểm này, vẫn chưa có Tunnel Token nên để trống.

Sau khi tạo Tunnel ở bước tiếp theo, sẽ điền token vào đây.

* Tạo thêm .gitignore

<img width="1920" height="1080" alt="Screenshot 2026-12-03 131936" src="https://github.com/user-attachments/assets/118bb7c6-38a3-4956-8277-075edc91a9ec" />

* Tạo cơ sở dữ liệu ban đầu

<img width="1920" height="1080" alt="Screenshot 2026-12-03 132042" src="https://github.com/user-attachments/assets/9d6266a9-aebd-4f31-84b8-fad4d2e4387a" />

* Kiểm tra file Docker Compose:
<img width="1920" height="1080" alt="Screenshot 2026-12-03 132203" src="https://github.com/user-attachments/assets/d1aa5889-1555-4f8c-9d60-7504abe1b3bf" />


* Đăng ký và cấu hình tên miền thật trên Cloudflare
 Sau khi đã đăng ký và cấu hình tên miền thật trên Cloudflare
<img width="1920" height="1080" alt="Screenshot 2026-12-03 132416" src="https://github.com/user-attachments/assets/3b257989-1262-47a7-b05d-2976d182992b" />


* Tạo Cloudflare Tunnel
+ Mở mục Networking.
+ Chọn Tunnels.
+ Chọn Create Tunnel.
+ Đặt tên:
<img width="1920" height="1080" alt="Screenshot 2026-12-03 132627" src="https://github.com/user-attachments/assets/d62e0afa-bd6d-4d57-a218-105a99d85593" />


+ Chọn loại môi trường Docker
<img width="1920" height="1080" alt="Screenshot 2026-12-03 133354" src="https://github.com/user-attachments/assets/1ce4ea66-3806-4084-8ee9-dff39f9bb655" />

<img width="1920" height="1080" alt="Screenshot 2026-12-03 134823" src="https://github.com/user-attachments/assets/f41ab62e-5d4a-4abc-b1ce-4e55aaa0f23c" />


+ Lấy Tunnel Token

<img width="1920" height="1080" alt="Screenshot 2026-12-03 133710" src="https://github.com/user-attachments/assets/4fb405f6-f54d-4b1e-900e-072ebf74b4a3" />
<img width="1920" height="1080" alt="Screenshot 2026-12-03 140106" src="https://github.com/user-attachments/assets/6f6afd97-0388-4e1b-81ca-5e107ad428aa" />


* Tạo hai Public Hostname
Trong Tunnel vừa tạo:
+ Chọn mục Routes 
+ Tạo tuyến thứ nhất:
<img width="1920" height="1080" alt="Screenshot 2026-12-03 140520" src="https://github.com/user-attachments/assets/4759bf9f-5507-4a0c-ab66-9e70fcb718b4" />

+ Tạo tuyến thứ hai:
<img width="1920" height="1080" alt="Screenshot 2026-12-03 140806" src="https://github.com/user-attachments/assets/e5eaad86-b92d-464d-b2bd-da5ed939816a" />


Sau khi tạo xong

<img width="1920" height="1080" alt="Screenshot 2026-12-03 140828" src="https://github.com/user-attachments/assets/fceca16e-fee7-4c3d-8bf0-dc4e3076935b" />

Kiểm tra Node-RED và phpMyAdmin
+ Node-RED
http://localhost:1881

<img width="1920" height="1080" alt="Screenshot 2026-12-03 141030" src="https://github.com/user-attachments/assets/68826700-0981-4f36-a2df-f47b486ae777" />
<img width="1920" height="1080" alt="Screenshot 2026-12-03 141046" src="https://github.com/user-attachments/assets/0fc36135-7b4d-4e7f-9421-508bf0a17ee4" />

* Chạy web
Website 1:
<img width="1920" height="1080" alt="Screenshot 2026-12-03 142317" src="https://github.com/user-attachments/assets/6cf4c6d0-2055-4401-ab77-20cae87bbe86" />


Đường link: https://www.thuyf.id.vn/

Website 2:

<img width="1920" height="1080" alt="Screenshot 2026-12-03 142446" src="https://github.com/user-attachments/assets/146b71d6-1789-47e9-ad46-158c1ce26575" />


Đường link: https://iot.thuyf.id.vn/

## Bài tập số 2
1. Yêu cầu bài tập
