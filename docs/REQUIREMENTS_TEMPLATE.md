# เอกสารความต้องการของระบบ (Software Requirements Specification)

> **วิธีใช้:** คัดลอกไฟล์นี้ไปเป็น `docs/REQUIREMENTS.md` แล้วแทนที่ข้อความใน `<...>` ทั้งหมด
> ลบหัวข้อที่ไม่เกี่ยวข้องได้ แต่ควรเขียนเหตุผลไว้ในหัวข้อ "สิ่งที่ไม่อยู่ในขอบเขต"

| รายการ | ค่า |
|---|---|
| ชื่อโปรเจกต์ | `<ชื่อโปรเจกต์>` |
| เวอร์ชันเอกสาร | `0.1.0` |
| สถานะ | Draft / In Review / Approved |
| ผู้จัดทำ | `<ชื่อ>` |
| ผู้อนุมัติ | `<ชื่อ>` |
| วันที่อัปเดตล่าสุด | `<YYYY-MM-DD>` |

## ประวัติการแก้ไข

| เวอร์ชัน | วันที่ | ผู้แก้ไข | รายละเอียด |
|---|---|---|---|
| 0.1.0 | `<YYYY-MM-DD>` | `<ชื่อ>` | สร้างเอกสารฉบับแรก |

---

## 1. บทนำ (Introduction)

### 1.1 วัตถุประสงค์
`<ระบบนี้สร้างขึ้นเพื่อแก้ปัญหาอะไร ให้ใคร>`

### 1.2 ขอบเขต (Scope)
**อยู่ในขอบเขต**
- `<ฟีเจอร์/งานที่ต้องทำ>`

**ไม่อยู่ในขอบเขต (Out of scope)**
- `<สิ่งที่จะไม่ทำในเฟสนี้ พร้อมเหตุผล>`

### 1.3 คำศัพท์และตัวย่อ
| คำ | ความหมาย |
|---|---|
| `<คำ>` | `<ความหมาย>` |

### 1.4 เอกสารอ้างอิง
- `<ลิงก์ Figma / API spec / เอกสารธุรกิจ>`

---

## 2. ภาพรวมระบบ (Overall Description)

### 2.1 ปัญหาและเป้าหมายทางธุรกิจ
| เป้าหมาย | ตัวชี้วัด (KPI) | ค่าเป้าหมาย |
|---|---|---|
| `<เช่น ลดเวลาออกใบเสนอราคา>` | `<เวลาเฉลี่ยต่อใบ>` | `<จาก 30 นาที เหลือ 5 นาที>` |

### 2.2 ผู้ใช้งานและบทบาท (User Roles)
| บทบาท | คำอธิบาย | สิทธิ์หลัก |
|---|---|---|
| Admin | `<...>` | `<...>` |
| User | `<...>` | `<...>` |

### 2.3 สมมติฐานและข้อจำกัด (Assumptions & Constraints)
- **สมมติฐาน:** `<เช่น ผู้ใช้มีอินเทอร์เน็ตตลอดเวลา>`
- **ข้อจำกัด:** `<เช่น ต้องใช้ PostgreSQL เดิมขององค์กร, งบประมาณ, กำหนดส่ง>`

### 2.4 ระบบภายนอกที่เกี่ยวข้อง (External Dependencies)
| ระบบ | ใช้ทำอะไร | รูปแบบการเชื่อมต่อ |
|---|---|---|
| `<Payment gateway>` | `<รับชำระเงิน>` | `<REST / Webhook>` |

---

## 3. ความต้องการเชิงฟังก์ชัน (Functional Requirements)

> รหัส `FR-xxx` ใช้อ้างอิงใน ticket / test case
> ลำดับความสำคัญแบบ MoSCoW: **M**ust / **S**hould / **C**ould / **W**on't

| รหัส | ความต้องการ | บทบาท | ลำดับความสำคัญ | เกณฑ์การยอมรับ (Acceptance Criteria) |
|---|---|---|---|---|
| FR-001 | `<ผู้ใช้สามารถสมัครสมาชิกด้วยอีเมล>` | User | Must | `<ได้รับอีเมลยืนยันภายใน 1 นาที>` |
| FR-002 | `<...>` | `<...>` | Should | `<...>` |

### 3.1 User Stories (ถ้ามี)
```
ในฐานะ <บทบาท>
ฉันต้องการ <สิ่งที่ต้องการทำ>
เพื่อ <ประโยชน์ที่ได้รับ>

เกณฑ์การยอมรับ:
  Given <สถานะเริ่มต้น>
  When  <การกระทำ>
  Then  <ผลลัพธ์ที่คาดหวัง>
```

---

## 4. ความต้องการที่ไม่ใช่ฟังก์ชัน (Non-Functional Requirements)

| รหัส | หมวด | ความต้องการ | วิธีวัดผล |
|---|---|---|---|
| NFR-001 | Performance | `<API ตอบกลับ p95 < 300ms>` | `<Load test 100 RPS>` |
| NFR-002 | Availability | `<Uptime ≥ 99.5% ต่อเดือน>` | `<Monitoring>` |
| NFR-003 | Security | `<รหัสผ่านเก็บด้วย bcrypt/argon2, ใช้ HTTPS ทั้งหมด>` | `<Security review>` |
| NFR-004 | Scalability | `<รองรับผู้ใช้พร้อมกัน 1,000 คน>` | `<Load test>` |
| NFR-005 | Maintainability | `<Test coverage ≥ 70%>` | `<CI report>` |
| NFR-006 | Compliance | `<PDPA: ขอความยินยอม, ลบข้อมูลได้>` | `<Checklist>` |
| NFR-007 | Portability | ทุก service ต้องรันได้ด้วย Docker (ดูหัวข้อ 6) | `docker compose up` สำเร็จบนเครื่องใหม่ |

---

## 5. สถาปัตยกรรมและข้อมูล (Architecture & Data)

### 5.1 แผนภาพสถาปัตยกรรม
```
[Browser] ──HTTPS──> [Reverse Proxy] ──> [App/API] ──> [Database]
                                             └──────> [Cache]
```
`<แทนที่ด้วยแผนภาพจริง หรือแนบลิงก์>`

### 5.2 Technology Stack
| ส่วน | เทคโนโลยี | เวอร์ชัน |
|---|---|---|
| Frontend | `<React / Next.js>` | `<...>` |
| Backend | `<Node.js / Go / Python>` | `<...>` |
| Database | `<PostgreSQL>` | `<16>` |
| Cache / Queue | `<Redis>` | `<7>` |
| Container | Docker / Docker Compose | `Docker ≥ 24, Compose v2` |

### 5.3 โมเดลข้อมูลหลัก
| Entity | ฟิลด์สำคัญ | ความสัมพันธ์ |
|---|---|---|
| `<User>` | `<id, email, role, created_at>` | `<1-N Order>` |

### 5.4 API (สรุป)
| Method | Endpoint | คำอธิบาย | Auth |
|---|---|---|---|
| GET | `/health` | Health check (ใช้กับ Docker healthcheck) | ไม่ต้อง |
| `<POST>` | `<...>` | `<...>` | `<JWT>` |

---

## 6. ความต้องการด้าน Docker และสภาพแวดล้อม (Containerization)

### 6.1 หลักการ
- ทุก service ต้องมี `Dockerfile` ของตัวเอง และรันได้ด้วย `docker compose up` คำสั่งเดียว
- ใช้ **multi-stage build** เพื่อให้ image สำหรับ production มีขนาดเล็ก
- Container ต้องรันด้วย **non-root user**
- ห้ามใส่ secret ลงใน image — ส่งผ่าน environment variable หรือ Docker secrets เท่านั้น
- Pin เวอร์ชันของ base image (เช่น `node:22-alpine` ไม่ใช่ `node:latest`)
- ทุก service ต้องมี `HEALTHCHECK` หรือ `healthcheck:` ใน compose
- Log ออกทาง stdout/stderr (ไม่เขียนลงไฟล์ใน container)

### 6.2 รายการ Service
| Service | Image / Build | Port (host:container) | Volume | ขึ้นกับ |
|---|---|---|---|---|
| `app` | build จาก `./Dockerfile` | `8080:8080` | - | `db`, `redis` |
| `db` | `postgres:16-alpine` | `5432:5432` (dev เท่านั้น) | `db_data` | - |
| `redis` | `redis:7-alpine` | `6379:6379` (dev เท่านั้น) | `redis_data` | - |
| `<service อื่น>` | `<...>` | `<...>` | `<...>` | `<...>` |

### 6.3 Environment Variables
> ค่าตัวอย่างอยู่ใน `.env.example` — ไฟล์ `.env` จริงห้าม commit

| ตัวแปร | จำเป็น | ค่าเริ่มต้น | คำอธิบาย |
|---|---|---|---|
| `APP_ENV` | ใช่ | `development` | `development` / `staging` / `production` |
| `APP_PORT` | ใช่ | `8080` | Port ของแอปใน container |
| `DATABASE_URL` | ใช่ | - | Connection string ของ database |
| `POSTGRES_USER` | ใช่ | `app` | ผู้ใช้ database |
| `POSTGRES_PASSWORD` | ใช่ | - | รหัสผ่าน database (secret) |
| `POSTGRES_DB` | ใช่ | `app` | ชื่อ database |
| `REDIS_URL` | ไม่ | `redis://redis:6379/0` | Connection string ของ Redis |
| `<ตัวแปรอื่น>` | `<...>` | `<...>` | `<...>` |

### 6.4 สภาพแวดล้อม (Environments)
| Environment | ไฟล์ Compose | ความแตกต่าง |
|---|---|---|
| Development | `docker-compose.yml` + `docker-compose.override.yml` | mount source code, hot reload, เปิด port db |
| Staging | `docker-compose.yml` + `docker-compose.prod.yml` | เหมือน production แต่ข้อมูลทดสอบ |
| Production | `docker-compose.yml` + `docker-compose.prod.yml` | ไม่เปิด port db, resource limits, restart policy |

### 6.5 คำสั่งที่ต้องรองรับ
```bash
cp .env.example .env              # ตั้งค่าครั้งแรก
docker compose up -d --build      # รันระบบ (dev)
docker compose logs -f app        # ดู log
docker compose exec app sh        # เข้า container
docker compose down               # หยุดระบบ
docker compose down -v            # หยุดและลบข้อมูล volume
docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d   # production
```

### 6.6 เกณฑ์การยอมรับด้าน Docker
- [ ] Clone repo ใหม่ → `cp .env.example .env` → `docker compose up` แล้วระบบใช้งานได้ภายใน `<5>` นาที
- [ ] `GET /health` ตอบ `200` และ `docker compose ps` แสดงทุก service เป็น `healthy`
- [ ] Production image ขนาดไม่เกิน `<200MB>`
- [ ] ไม่มี secret อยู่ใน image (`docker history` ตรวจแล้ว)
- [ ] สแกนช่องโหว่ image (เช่น `docker scout` / `trivy`) ไม่พบระดับ Critical
- [ ] ข้อมูลใน database ยังอยู่หลัง `docker compose down` / `up` ใหม่

---

## 7. การ Deploy และ CI/CD

| ขั้นตอน | เครื่องมือ | รายละเอียด |
|---|---|---|
| Lint & Test | `<GitHub Actions>` | รันทุก Pull Request |
| Build image | `docker build` | tag ด้วย git SHA และ semver |
| Push image | `<GHCR / Docker Hub / ECR>` | `<registry/org/app:tag>` |
| Deploy | `<Compose บน VM / Kubernetes / Cloud Run>` | `<...>` |
| Rollback | `<deploy image tag ก่อนหน้า>` | ภายใน `<10>` นาที |

---

## 8. Monitoring, Logging และ Backup
- **Logging:** `<เช่น stdout → Loki / CloudWatch>`
- **Metrics & Alert:** `<Prometheus + Grafana / Uptime Kuma>`
- **Backup:** `<pg_dump ทุกวัน เก็บ 14 วัน>` และทดสอบ restore `<ทุกเดือน>`

---

## 9. การทดสอบ (Testing)
| ประเภท | เครื่องมือ | ขอบเขต |
|---|---|---|
| Unit test | `<...>` | `<...>` |
| Integration test | `<รันใน docker compose>` | `<...>` |
| E2E test | `<Playwright>` | `<...>` |
| Load test | `<k6>` | อ้างอิง NFR-001, NFR-004 |

---

## 10. ความเสี่ยง (Risks)
| ความเสี่ยง | โอกาส | ผลกระทบ | แนวทางรับมือ |
|---|---|---|---|
| `<...>` | สูง/กลาง/ต่ำ | สูง/กลาง/ต่ำ | `<...>` |

## 11. Timeline / Milestones
| Milestone | ส่งมอบ | กำหนด |
|---|---|---|
| M1 | `<ออกแบบ + Docker dev environment>` | `<YYYY-MM-DD>` |
| M2 | `<MVP>` | `<YYYY-MM-DD>` |
| M3 | `<Production>` | `<YYYY-MM-DD>` |

## 12. การอนุมัติ (Sign-off)
| บทบาท | ชื่อ | ลายเซ็น | วันที่ |
|---|---|---|---|
| Product Owner | | | |
| Tech Lead | | | |
| ลูกค้า / ผู้ว่าจ้าง | | | |
