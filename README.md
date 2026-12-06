# Project Requirement Template

Template เอกสาร Requirement (LaTeX) ของโปรเจกต์ พร้อมไฟล์ Docker ตั้งต้น

## โครงสร้าง

```
.
├── docs/
│   └── requirements.tex                      # แม่แบบเอกสาร SRS แบบ LaTeX (หัวข้อ Docker อยู่ข้อ 6)
└── docker/
    ├── Dockerfile.template                   # multi-stage, non-root, healthcheck
    ├── docker-compose.template.yml           # app + PostgreSQL + Redis
    ├── docker-compose.override.template.yml  # สำหรับ development
    ├── docker-compose.prod.template.yml      # สำหรับ production
    ├── .env.example
    └── .dockerignore
```

## เขียนเอกสาร Requirement

1. แก้ข้อมูลโปรเจกต์ที่ต้นไฟล์ `docs/requirements.tex` (`\ProjectName`, `\DocVersion`, `\DocAuthor` ฯลฯ)
2. กรอกช่องที่เขียนว่า `\ph{...}` ซึ่งจะแสดงเป็นตัวเอียงสีเทาใน PDF ค้นหาคำว่า `\ph{` เพื่อดูว่ายังเหลือช่องไหนที่ไม่ได้กรอก
3. คอมไพล์ด้วย **XeLaTeX** (จำเป็นสำหรับภาษาไทย)

   ```bash
   cd docs && latexmk -xelatex requirements.tex
   ```

   ถ้ายังไม่มี LaTeX บน Debian/Ubuntu ติดตั้งได้ด้วยคำสั่งนี้

   ```bash
   sudo apt-get install texlive-xetex texlive-latex-extra texlive-fonts-recommended fonts-thai-tlwg latexmk
   ```

   ฟอนต์เริ่มต้นคือ Laksaman (จาก `fonts-thai-tlwg`) ถ้าต้องการใช้ TH Sarabun New ให้แก้บรรทัด `\setmainfont` ส่วนบน Overleaf ให้ตั้ง Compiler เป็น XeLaTeX และถ้าหาฟอนต์ไม่เจอ ให้อัปโหลดไฟล์ฟอนต์ขึ้นไปในโปรเจกต์

## ใช้ไฟล์ Docker

```bash
cp docker/Dockerfile.template Dockerfile
cp docker/docker-compose.template.yml docker-compose.yml
cp docker/docker-compose.override.template.yml docker-compose.override.yml
cp docker/docker-compose.prod.template.yml docker-compose.prod.yml
cp docker/.env.example .env
cp docker/.dockerignore .dockerignore
```

แก้ base image และคำสั่ง build ใน `Dockerfile` ให้ตรงกับภาษาที่ใช้ แล้วรัน

```bash
docker compose up -d --build
```

ตาราง service, environment variable และเกณฑ์การยอมรับด้าน Docker อยู่ในข้อ 6 ของเอกสาร requirement
