## Họ và tên: Trần Thị Thùy
## Lớp: K59KTP.K01
## MSSV: K235480106070

# BÀI TẬP LỚN PHÁP TRIỂN ỨNG DỤNG TRÊN NỀN WEB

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

  /  <h2>Giới thiệu</h2>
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

  /  # WEBSITE 1
    server {
        listen 80;
        server_name thuyf.id.vn www.thuyf.id.vn;

        root /usr/share/nginx/html/website1;
        index index.html;

        location / {
            try_files $uri $uri/ =404;
        }
    }

  /  # WEBSITE 2
    server {
        listen 80;
        server_name iot.thuyf.id.vn;

        root /usr/share/nginx/html/website2;
        index index.html;

        location / {
            try_files $uri $uri/ =404;
        }
    }

/    # Chặn hostname không được khai báo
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

 / # 1. NGINX WEB SERVER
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

 / # 2. NODE-RED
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

/  # 3. MARIADB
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

 / # 4. PHPMYADMIN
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

/  # 5. CLOUDFLARED
  cloudflared:
    image: cloudflare/cloudflared:latest
    container_name: thuy_cloudflared
    restart: unless-stopped

    command: tunnel --no-autoupdate run --token ${TUNNEL_TOKEN}

    depends_on:
      - nginx

    networks:
      - web_network

/# VOLUME LUU DU LIEU
volumes:
  mariadb_data:
  nodered_data:

/# NETWORK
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
### 4. Tổng kết
#### Kết quả đạt được

Qua quá trình thực hiện bài tập, em đã tìm hiểu và xây dựng được môi trường máy chủ Linux sử dụng WSL trên hệ điều hành Windows. Đồng thời, em đã cài đặt và sử dụng Docker, Docker Compose để tổ chức, quản lý các dịch vụ trong hệ thống.

Cụ thể, các nội dung đã được triển khai bao gồm:

- Thiết lập môi trường Linux Ubuntu trên WSL.

- Cài đặt và kiểm tra Docker cùng Docker Compose.

- Xây dựng cấu trúc dự án có tên BTL_Web_TranThiThuy theo yêu cầu của đề bài.

- Sử dụng Docker Compose để tổ chức năm dịch vụ gồm Nginx, Node-RED, MariaDB, phpMyAdmin và Cloudflare Tunnel.

- Cấu hình Nginx Virtual Host để vận hành hai website độc lập trên cùng một máy chủ.

- Triển khai website Dòng Chảy Lịch Sử và website Hotel T.T với hai tên miền phụ khác nhau.

- Tích hợp Cloudflare Tunnel nhằm đưa các website lên Internet và hỗ trợ truy cập thông qua HTTPS.

- Hiển thị đầy đủ thông tin cá nhân của sinh viên trên cả hai website.
- 
#### Các lỗi kỹ thuật gặp phải và phương pháp khắc phục

#### Lỗi container Cloudflared liên tục khởi động lại

- Trong quá trình triển khai, container Cloudflared xuất hiện trạng thái 	Restarting, khiến hệ thống không thể kết nối ổn định với Cloudflare Tunnel.

- Nguyên nhân có thể do thông tin xác thực Tunnel, cấu hình kết nối hoặc lỗi mạng.

- Phương pháp xử lý là kiểm tra nhật ký bằng lệnh docker compose logs, xác minh Tunnel Token và kiểm tra khả năng kết nối giữa Cloudflared với Nginx.

Lỗi Nginx không trả về phản hồi HTTP

- Khi kiểm tra bằng lệnh curl -I http://localhost:8081, hệ thống xuất hiện thông báo Empty reply from server.

- Nguyên nhân cụ thể cần được xác định bằng cách kiểm tra nhật ký Nginx, ánh xạ cổng Docker và cấu hình máy chủ ảo.

- Phương pháp xử lý là sử dụng nginx -t để kiểm tra cú pháp, nginx -T để kiểm tra cấu hình thực tế và curl -v để phân tích quá trình kết nối HTTP.

Khó khăn trong cấu hình định tuyến đa tên miền

- Trong quá trình triển khai nhiều website trên cùng một máy chủ, việc phân biệt yêu cầu theo từng tên miền đòi hỏi cấu hình Virtual Host chính xác.

- Phương pháp xử lý là khai báo các khối server riêng biệt trong Nginx, sử dụng server_name để xác định tên miền và root để chỉ định thư mục website tương ứng.

#### Bài học kinh nghiệm

Qua bài tập, em hiểu rõ hơn về cách xây dựng môi trường máy chủ Linux bằng WSL, cách quản lý các dịch vụ độc lập thông qua Docker và Docker Compose.

Bên cạnh đó, em nắm được nguyên lý hoạt động của Web Server Nginx, phương pháp cấu hình Virtual Host để triển khai nhiều website trên cùng một máy chủ và vai trò của Cloudflare Tunnel trong việc công khai dịch vụ lên Internet mà không cần mở cổng trực tiếp trên router.

Đặc biệt, em nhận thấy việc kiểm tra nhật ký container, quản lý volume và sao lưu cấu hình trước khi chỉnh sửa là những yếu tố quan trọng để bảo đảm tính ổn định và an toàn của hệ thống.

#### Hướng phát triển

Trong thời gian tới, hệ thống có thể tiếp tục được mở rộng bằng cách triển khai thêm các tên miền phụ, tích hợp các dịch vụ Backend API, kết nối cơ sở dữ liệu với các website và xây dựng hệ thống giám sát trạng thái container nhằm nâng cao hiệu quả quản lý máy chủ.

## Bài tập số 2
### 1. Bài làm
* Kiểm tra lại hạ tầng bài tập 1
Kiểm tra các container:
<img width="1920" height="1080" alt="Screenshot 2026-12-03 164353" src="https://github.com/user-attachments/assets/e26ab94b-1009-4277-b5a4-75079135a782" />


* Tạo Backend API bằng Node-RED
Mở Node-RED
Cấu hình node HTTP In
<img width="1920" height="1080" alt="Screenshot 2026-12-03 165909" src="https://github.com/user-attachments/assets/0090cd4e-ab18-4fee-8468-85144796613e" />


Cấu hình node Function
<img width="1920" height="1080" alt="Screenshot 2026-12-03 165950" src="https://github.com/user-attachments/assets/71032bbb-2fde-46e9-8904-e5bf8816a603" />


Cấu hình HTTP Response
<img width="1920" height="1080" alt="Screenshot 2026-12-03 170013" src="https://github.com/user-attachments/assets/d88412b3-5cac-4c38-a15e-c9234091bd37" />


Deploy Flow
<img width="1920" height="1080" alt="Screenshot 2026-12-03 170130" src="https://github.com/user-attachments/assets/d5c412a0-ba92-48e2-af15-2a8b9bba403f" />




* Kiểm tra API bằng trình duyệt
<img width="1920" height="1080" alt="Screenshot 2026-12-03 170302" src="https://github.com/user-attachments/assets/0d996d17-817a-4f65-9d65-8fa3f9f69cb3" />


* Cấu hình Nginx Reverse Proxy cho API
+ Đây là bước kết nối Frontend với Backend.
+ Chúng ta sẽ sử dụng tên miền mới: banhang.thuyf.id.vn
Mục tiêu:
+ Khi người dùng truy cập website, Nginx phục vụ giao diện cửa hàng hoa.
+ Khi JavaScript gọi /api/hoa, Nginx chuyển tiếp yêu cầu sang Node-RED.
+ Trình duyệt nhận JSON thông qua cùng một hostname HTTPS.

* Tạo thư mục cửa hàng hoa
<img width="1920" height="1080" alt="Screenshot 2026-12-03 170611" src="https://github.com/user-attachments/assets/8cce3bd8-989d-47e8-be42-665ebb8e7acb" />

* Thêm thư mục banhang vào Docker Compose
Bổ sung thêm vào NGINX dòng
- ./banhang:/usr/share/nginx/html/banhang:ro vào NGINX
<img width="1920" height="1080" alt="Screenshot 2026-12-03 170852" src="https://github.com/user-attachments/assets/6a01b100-469f-4c5e-a4ac-d11dec758b5c" />

* Sửa cấu hình nginx.conf
<img width="1920" height="1080" alt="Screenshot 2026-12-03 171307" src="https://github.com/user-attachments/assets/4c42402b-90a8-4cc8-931d-0a29b2c3c7d5" />

Code:
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    sendfile on;

   / # WEBSITE 1
    server {
        listen 80;
        server_name thuyf.id.vn www.thuyf.id.vn;

        root /usr/share/nginx/html/website1;
        index index.html;

        location / {
            try_files $uri $uri/ =404;
        }
    }

   / # WEBSITE 2
    server {
        listen 80;
        server_name iot.thuyf.id.vn;

        root /usr/share/nginx/html/website2;
        index index.html;

        location / {
            try_files $uri $uri/ =404;
        }
    }

   / # WEBSITE CUA HANG HOA
    server {
        listen 80;
        server_name banhang.thuyf.id.vn;

        root /usr/share/nginx/html/banhang;
        index index.html;

        # API NODE-RED
        location /api/ {
            proxy_pass http://nodered:1881;

            proxy_http_version 1.1;

            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
        }

       / # GIAO DIEN WEBSITE
        location / {
            try_files $uri $uri/ =404;
        }
    }

    server {
        listen 80 default_server;
        server_name _;
        return 444;
    }
}
* Khởi động lại Nginx
<img width="1920" height="1080" alt="Screenshot 2026-12-03 171509" src="https://github.com/user-attachments/assets/c15badf7-0f51-4b5c-9e62-3aba16a53b68" />
<img width="1920" height="1080" alt="Screenshot 2026-12-03 171551" src="https://github.com/user-attachments/assets/abefaa55-e95e-46ad-833a-79d9d9ab0002" />


* Thiết kế giao diện cửa hàng bán hoa
- Tạo file html
<img width="1920" height="1080" alt="Screenshot 2026-12-03 171817" src="https://github.com/user-attachments/assets/94c3e876-581f-4dc4-8f6d-0f17d880772d" />

* Giải thích JavaScript Fetch API
Ý nghĩa:
fetch(): Gửi yêu cầu HTTP đến Backend.
/api/hoa: Địa chỉ Endpoint.
response.json(): Chuyển phản hồi JSON thành đối tượng JavaScript.
data.dssv: Lấy danh sách dữ liệu.
data.tongTien: Lấy tổng tiền.
data.soLuong: Lấy số lượng bản ghi.
Vì website và API cùng hostname banhang.thuyf.id.vn, trình duyệt không gặp vấn đề CORS giữa hai domain và không bị Mixed Content khi truy cập bằng HTTPS.

<img width="1920" height="1080" alt="Screenshot 2026-12-03 172120" src="https://github.com/user-attachments/assets/cb0a5dc4-c2b5-45e2-a0f7-958da27e797c" />
<img width="1920" height="1080" alt="Screenshot 2026-12-03 172917" src="https://github.com/user-attachments/assets/1dd42313-e123-4d8e-9999-ec828106b0cb" />

* Chạy trang web bán hoa
Link: https://banhang.thuyf.id.vn/
<img width="1920" height="1080" alt="Screenshot 2026-12-03 173021" src="https://github.com/user-attachments/assets/687b796d-d368-4626-973e-85015475250f" />
<img width="1920" height="1080" alt="Screenshot 2026-12-03 173048" src="https://github.com/user-attachments/assets/3511e51e-9e18-42e4-8b7a-d7a02d85219c" />


### 2.3 Tổng kết và bài học kinh nghiệm

#### Kết quả đạt được

Qua quá trình thực hiện bài tập, em đã tìm hiểu và triển khai các thành phần cơ bản của một hệ thống cung cấp dịch vụ API trên nền tảng hạ tầng Docker đã xây dựng ở bài tập 1.

Các nội dung thực hiện bao gồm:

   Xây dựng Backend API bằng Node-RED thông qua các node HTTP In, Function và HTTP Response.
  
   Thiết kế thuật toán xử lý dữ liệu bằng JavaScript, thực hiện lấy danh sách sản phẩm hoa, lọc sản phẩm theo giá và tính toán giá trị hàng tồn kho.
  
   Cấu hình Nginx Reverse Proxy nhằm định tuyến các yêu cầu API từ phía Client đến dịch vụ Node-RED.
  
   Xây dựng giao diện website cửa hàng hoa tươi Flower Shop bằng HTML, CSS và JavaScript với tông màu chủ đạo hồng và xanh dương.
  
   Sử dụng Fetch API để gửi yêu cầu HTTP, tiếp nhận dữ liệu JSON từ Backend và hiển thị danh sách sản phẩm lên giao diện.
  
   Tìm hiểu cách tích hợp dịch vụ API với tên miền và hệ thống HTTPS thông qua Cloudflare Tunnel.
   
#### Những lỗi kỹ thuật gặp phải và phương pháp khắc phục

#### Lỗi Cloudflare Tunnel không hoạt động
  
Hiện tượng: Container thuy_cloudflared liên tục khởi động lại, trạng thái hiển thị Restarting (1), khiến người dùng không thể truy cập website thông qua tên miền đã đăng ký.

Nguyên nhân: Có thể xuất phát từ cấu hình Tunnel, thông tin xác thực, kết nối mạng hoặc khả năng kết nối đến dịch vụ Nginx.

#### Phương pháp kiểm tra và khắc phục:
  
Sử dụng lệnh docker compose logs --tail=100 cloudflared để kiểm tra nhật ký hoạt động.

   Kiểm tra thông tin cấu hình Cloudflare Tunnel và token xác thực.
   
   Kiểm tra kết nối mạng Docker giữa Cloudflared và Nginx.
   
   Khởi động lại dịch vụ sau khi xác định và điều chỉnh nguyên nhân lỗi.
   
#### Lỗi Nginx không trả về phản hồi HTTP
  
Hiện tượng: Khi thực hiện lệnh curl -I http://localhost:8081, hệ thống xuất hiện thông báo Empty reply from server.

Nguyên nhân: Nginx chưa trả về phản hồi HTTP hợp lệ. Nguyên nhân cụ thể cần được xác định thông qua nhật ký container, cấu hình cổng và quá trình xử lý yêu cầu.

#### Phương pháp kiểm tra và khắc phục:

   Sử dụng docker compose ps -a để kiểm tra trạng thái container.
   
   Sử dụng docker compose exec nginx nginx -t để kiểm tra cú pháp cấu hình.
   
   Sử dụng docker compose logs --tail=100 nginx để xác định lỗi trong quá trình hoạt động.
   
   Kiểm tra cấu hình ánh xạ cổng giữa máy chủ và container Nginx.
   
   Kiểm tra cấu hình Reverse Proxy và khả năng kết nối đến Node-RED.
   
#### Khó khăn trong quá trình tích hợp Frontend và Backend

Hiện tượng: Giao diện website có thể không hiển thị dữ liệu nếu yêu cầu Fetch API không nhận được phản hồi từ Backend.

Nguyên nhân: Có thể do sai đường dẫn API, Backend chưa hoạt động hoặc Nginx chưa định tuyến chính xác.

#### Phương pháp khắc phục:
  
Kiểm tra API trực tiếp trên Node-RED.

Kiểm tra đường dẫn /api/hoa trong cấu hình Nginx.

Sử dụng công cụ Developer Tools của trình duyệt để theo dõi yêu cầu trong tab Network và lỗi trong Console.

Kiểm tra cấu trúc JSON trả về để bảo đảm JavaScript xử lý đúng dữ liệu.

#### Bài học kinh nghiệm

Qua quá trình thực hiện bài tập, em rút ra một số bài học kinh nghiệm:

   Hiểu rõ hơn về nguyên lý hoạt động của kiến trúc Client – Server và quy trình trao đổi dữ liệu giữa Frontend và Backend thông qua RESTful API.
  
   Nắm được cách xây dựng API bằng Node-RED và sử dụng JavaScript để thiết kế thuật toán xử lý dữ liệu.
  
   Hiểu được vai trò của Nginx Reverse Proxy trong việc định tuyến yêu cầu và kết nối các dịch vụ trong hệ thống.
  
   Biết cách sử dụng Fetch API để giao tiếp với Backend và hiển thị dữ liệu JSON lên giao diện website.
  
   Nâng cao kỹ năng quản lý container, kiểm tra nhật ký hệ thống và xử lý các lỗi phát sinh trong môi trường Docker.
  
   Nhận thức được tầm quan trọng của việc kiểm tra từng thành phần độc lập trước khi tích hợp toàn bộ hệ thống.
  
  #### Hướng phát triển

   Trong thời gian tới, hệ thống cửa hàng hoa có thể được mở rộng bằng cách bổ sung chức năng tìm kiếm sản phẩm, quản lý giỏ hàng, đặt hàng trực tuyến, quản lý đơn hàng và kết nối cơ sở dữ liệu MariaDB để lưu trữ thông tin sản phẩm và khách hàng lâu dài.
  
   Ngoài ra, có thể phát triển thêm các API phục vụ quản lý sản phẩm, cập nhật số lượng tồn kho và thống kê doanh thu nhằm nâng cao tính hoàn thiện của hệ thống.
   
