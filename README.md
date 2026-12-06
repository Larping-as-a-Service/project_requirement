# Project Requirement Template

Template สำหรับเขียนเอกสาร Requirement ของโปรเจกต์ พร้อมไฟล์ Docker ตั้งต้น

## โครงสร้าง

```
.
├── docs/
│   └── REQUIREMENTS_TEMPLATE.md              # แม่แบบเอกสาร SRS (หัวข้อ Docker อยู่ข้อ 6)
└── docker/
    ├── Dockerfile.template                   # multi-stage, non-root, healthcheck
    ├── docker-compose.template.yml           # app + PostgreSQL + Redis
    ├── docker-compose.override.template.yml  # สำหรับ development
    ├── docker-compose.prod.template.yml      # สำหรับ production
    ├── .env.example
    └── .dockerignore
```

## วิธีใช้

1. คัดลอกเอกสาร requirement แล้วกรอกข้อมูลในช่อง `<...>`

   ```bash
   cp docs/REQUIREMENTS_TEMPLATE.md docs/REQUIREMENTS.md
   ```

2. คัดลอกไฟล์ Docker ไปไว้ที่ root ของโปรเจกต์

   ```bash
   cp docker/Dockerfile.template Dockerfile
   cp docker/docker-compose.template.yml docker-compose.yml
   cp docker/docker-compose.override.template.yml docker-compose.override.yml
   cp docker/docker-compose.prod.template.yml docker-compose.prod.yml
   cp docker/.env.example .env
   cp docker/.dockerignore .dockerignore
   ```

3. แก้ base image และคำสั่ง build ใน `Dockerfile` ให้ตรงกับภาษาที่ใช้ แล้วรัน

   ```bash
   docker compose up -d --build
   ```

ตาราง service, environment variable และเกณฑ์การยอมรับด้าน Docker อยู่ในข้อ 6 ของเอกสาร requirement
