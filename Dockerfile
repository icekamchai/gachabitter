# ใช้ Image พื้นฐานที่มี Flutter ติดตั้งมาให้แล้ว (ประหยัดเวลาเซ็ตอัปไปได้เยอะครับ)
FROM ghcr.io/cirruslabs/flutter:stable

# ตั้งค่า Working Directory ด้านใน Container
WORKDIR /app

# จัดการเรื่อง Permission ของ Git เล็กน้อย (ป้องกัน Error บน Windows/Linux)
RUN git config --global --add safe.directory /app

# เปิดพอร์ต 8080 สำหรับ Web Server
EXPOSE 8080