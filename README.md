# Project Requirement Template

[![Build PDF](https://github.com/Larping-as-a-Service/project_requirement/actions/workflows/build-pdf.yml/badge.svg)](https://github.com/Larping-as-a-Service/project_requirement/actions/workflows/build-pdf.yml)

Template เอกสาร Requirement (Software Requirements Specification) แบบ LaTeX ภาษาไทย คอมไพล์ด้วย Docker และ build PDF อัตโนมัติด้วย GitHub Actions

## โครงสร้าง

```
.
├── .github/workflows/build-pdf.yml   # GitHub Actions: build PDF อัตโนมัติ
├── Dockerfile                        # image LaTeX (XeLaTeX + ฟอนต์ไทย) และขั้นตอนคอมไพล์
├── Makefile                          # make = คอมไพล์เป็น PDF ด้วย Docker
├── src/                              # source ของเอกสาร
│   ├── requirements.tex              # ไฟล์หลัก: รวมทุกหัวข้อด้วย \input
│   ├── config/
│   │   ├── project-info.tex          # ชื่อโปรเจกต์ เวอร์ชัน ผู้จัดทำ (แก้ไฟล์นี้ก่อน)
│   │   └── preamble.tex              # แพ็กเกจ ฟอนต์ไทย มาโคร
│   ├── sections/                     # 1 ไฟล์ = 1 หัวข้อ = ขึ้นหน้าใหม่
│   │   ├── 00-titlepage.tex
│   │   ├── 00-revision-history.tex
│   │   ├── 01-introduction.tex
│   │   ├── 02-overall-description.tex
│   │   ├── 03-functional-requirements.tex
│   │   ├── 03-device-status.tex          # สถานะของเครื่อง (state diagram)
│   │   ├── 03-user-stories.tex
│   │   ├── 04-non-functional-requirements.tex
│   │   ├── 05-architecture.tex
│   │   ├── 06-docker.tex             # ความต้องการด้าน Docker
│   │   ├── 07-deployment.tex
│   │   ├── 08-monitoring.tex
│   │   ├── 09-testing.tex
│   │   ├── 10-risks.tex
│   │   ├── 11-timeline.tex
│   │   └── 12-sign-off.tex
│   └── figures/                      # รูปภาพ และ diagram ที่วาดด้วย TikZ (*.tex)
└── build/                            # ไฟล์ที่คอมไพล์แล้ว (ไม่ commit)
```

## เขียนเอกสาร

1. แก้ข้อมูลโปรเจกต์ใน `src/config/project-info.tex` (`\ProjectName`, `\DocVersion`, `\DocAuthor` ฯลฯ)
2. เขียนเนื้อหาแต่ละหัวข้อในไฟล์ของมันใน `src/sections/` โดยแต่ละหัวข้อจะขึ้นหน้าใหม่
   - **เพิ่ม ลบ หรือสลับหัวข้อ:** แก้บรรทัด `\input{...}` ใน `src/requirements.tex`
   - **ไม่ต้องการให้ขึ้นหน้าใหม่:** ใส่ `%` หน้าบรรทัด `\sectionbreak` ในไฟล์เดียวกัน
3. กรอกช่องที่เขียนว่า `\ph{...}` ซึ่งจะแสดงเป็นตัวเอียงสีเทาใน PDF ค้นหาคำว่า `\ph{` เพื่อดูว่ายังเหลือช่องไหนที่ไม่ได้กรอก
4. รูปภาพให้วางไว้ใน `src/figures/` แล้วอ้างถึงด้วย `\includegraphics[width=\linewidth]{ชื่อไฟล์}`
5. diagram วาดด้วย TikZ เก็บไว้ใน `src/figures/*.tex` แล้วใส่ในเอกสารด้วย `\input{figures/ชื่อไฟล์}` ใช้สไตล์ที่เตรียมไว้ใน `preamble.tex` ให้สีตรงกันทุกรูป
   - `state=dgNormal` (น้ำเงิน) ปกติ, `dgGood` (เขียว) ผลลัพธ์ที่ต้องการ, `dgWait` (ส้ม) รอหรือกำลังดำเนินการ, `dgBad` (แดง) ผิดพลาด, `dgEnd` (เทา) สิ้นสุด
   - `proc` = ขั้นตอน, `decide` = จุดตัดสินใจ, `startdot` / `enddot` = จุดเริ่มและจุดสิ้นสุด

## คอมไพล์เป็น PDF

### ด้วย Docker (แนะนำ)

ไม่ต้องติดตั้ง LaTeX หรือฟอนต์ไทยบนเครื่อง ใช้แค่ Docker รันคำสั่งนี้ที่ root ของ repo

```bash
make
```

จะได้ไฟล์ `build/requirements.pdf` ครั้งแรกจะช้าเพราะต้องดาวน์โหลด TeX Live (ประมาณ 1 GB) ครั้งต่อไป Docker จะใช้ cache และ `make` จะคอมไพล์ใหม่เฉพาะเมื่อไฟล์ใน `src/` มีการแก้ไข ถ้าเอกสารมี error คำสั่งจะล้มเหลวและแสดง error ของ LaTeX ให้ดู

| คำสั่ง | ทำอะไร |
|---|---|
| `make` หรือ `make pdf` | คอมไพล์เป็น PDF |
| `make watch` | คอมไพล์ใหม่อัตโนมัติทุกครั้งที่บันทึกไฟล์ (Ctrl+C เพื่อหยุด) |
| `make shell` | เข้า shell ใน container ที่มี LaTeX |
| `make image` | สร้าง image LaTeX (`srs-latex`) ไว้ใช้กับ `watch` และ `shell` |
| `make clean` | ลบ `build/` |
| `make distclean` | ลบ `build/` และ image LaTeX |
| `make help` | แสดงคำสั่งทั้งหมด |

ถ้าไม่มี `make` (เช่นบน Windows ที่ไม่ได้ใช้ WSL) ใช้คำสั่ง Docker ตรง ๆ แทนได้

```bash
docker build -o build .
```

### ด้วย GitHub Actions (อัตโนมัติ)

Workflow `Build PDF` จะทำงานเองเมื่อมีการแก้ไฟล์ใน `src/`, `Dockerfile` หรือตัว workflow

| เหตุการณ์ | ผลลัพธ์ |
|---|---|
| push เข้า `main` หรือเปิด / อัปเดต Pull Request | ได้ PDF ใน **Artifacts** ของ workflow run (แท็บ Actions → เลือก run → `requirements-pdf`) |
| push tag ขึ้นต้นด้วย `v` เช่น `v1.0.0` | สร้าง **GitHub Release** พร้อมแนบไฟล์ `requirements-v1.0.0.pdf` |
| กด **Run workflow** ในแท็บ Actions | build ใหม่ได้ทุกเมื่อ |

ออกเวอร์ชันเอกสารด้วยคำสั่งนี้

```bash
git tag v1.0.0
```

```bash
git push origin v1.0.0
```

### ด้วย LaTeX บนเครื่อง

ต้องใช้ **XeLaTeX** (จำเป็นสำหรับภาษาไทย)

```bash
cd src && latexmk -xelatex -outdir=../build requirements.tex
```

ถ้ายังไม่มี LaTeX บน Debian/Ubuntu ติดตั้งได้ด้วยคำสั่งนี้

```bash
sudo apt-get install texlive-xetex texlive-latex-extra texlive-fonts-recommended fonts-thai-tlwg latexmk
```

ฟอนต์เริ่มต้นคือ Laksaman (จาก `fonts-thai-tlwg`) ถ้าต้องการใช้ TH Sarabun New ให้แก้บรรทัด `\setmainfont` ใน `src/config/preamble.tex` ส่วนบน Overleaf ให้อัปโหลดโฟลเดอร์ `src/` ตั้ง Compiler เป็น XeLaTeX และถ้าหาฟอนต์ไม่เจอ ให้อัปโหลดไฟล์ฟอนต์ขึ้นไปด้วย
