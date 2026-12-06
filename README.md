# Project Requirement Template

Template เอกสาร Requirement (Software Requirements Specification) แบบ LaTeX ภาษาไทย

## โครงสร้าง

```
.
├── docs/
│   ├── requirements.tex                      # ไฟล์หลัก: รวมทุกหัวข้อด้วย \input
│   ├── config/
│   │   ├── project-info.tex                  # ชื่อโปรเจกต์ เวอร์ชัน ผู้จัดทำ (แก้ไฟล์นี้ก่อน)
│   │   └── preamble.tex                      # แพ็กเกจ ฟอนต์ไทย มาโคร
│   ├── sections/                             # 1 ไฟล์ = 1 หัวข้อ = ขึ้นหน้าใหม่
│   │   ├── 00-titlepage.tex
│   │   ├── 00-revision-history.tex
│   │   ├── 01-introduction.tex
│   │   ├── 02-overall-description.tex
│   │   ├── 03-functional-requirements.tex
│   │   ├── 04-non-functional-requirements.tex
│   │   ├── 05-architecture.tex
│   │   ├── 06-docker.tex                     # ความต้องการด้าน Docker
│   │   ├── 07-deployment.tex
│   │   ├── 08-monitoring.tex
│   │   ├── 09-testing.tex
│   │   ├── 10-risks.tex
│   │   ├── 11-timeline.tex
│   │   └── 12-sign-off.tex
│   └── Dockerfile                            # คอมไพล์ requirements.tex เป็น PDF ด้วย Docker
```

## เขียนเอกสาร Requirement

1. แก้ข้อมูลโปรเจกต์ใน `docs/config/project-info.tex` (`\ProjectName`, `\DocVersion`, `\DocAuthor` ฯลฯ)
2. เขียนเนื้อหาแต่ละหัวข้อในไฟล์ของมันใน `docs/sections/` โดยแต่ละหัวข้อจะขึ้นหน้าใหม่ ถ้าจะเพิ่ม ลบ หรือสลับหัวข้อ ให้แก้บรรทัด `\input{...}` ใน `docs/requirements.tex` และถ้าไม่ต้องการให้ขึ้นหน้าใหม่ ให้ปิดบรรทัด `\sectionbreak` ในไฟล์เดียวกัน
3. กรอกช่องที่เขียนว่า `\ph{...}` ซึ่งจะแสดงเป็นตัวเอียงสีเทาใน PDF ค้นหาคำว่า `\ph{` เพื่อดูว่ายังเหลือช่องไหนที่ไม่ได้กรอก
4. คอมไพล์ด้วย **Docker** (แนะนำ ไม่ต้องติดตั้ง LaTeX หรือฟอนต์ไทยบนเครื่อง)

   รันคำสั่งนี้ที่ **root ของ repo** (ไม่ใช่ในโฟลเดอร์ `docs`) ใช้ได้ทั้ง Linux, macOS และ Windows

   ```bash
   docker build -o docs/build docs
   ```

   จะได้ไฟล์ `docs/build/requirements.pdf` ถ้าเอกสารมี error คำสั่ง build จะล้มเหลวและแสดง error ของ LaTeX ให้ดู ครั้งแรกจะช้าเพราะต้องดาวน์โหลด TeX Live (ประมาณ 1 GB) แต่ครั้งต่อไป Docker จะใช้ cache ทำให้เร็วขึ้น

   ถ้าแก้เอกสารบ่อย ๆ จะสร้าง image ไว้ใช้ซ้ำแล้ว mount โฟลเดอร์เข้าไปแทนก็ได้ (Linux / macOS)

   ```bash
   docker build --target tex -t srs-latex docs
   ```

   ```bash
   docker run --rm --user "$(id -u):$(id -g)" -v "$PWD/docs:/work" srs-latex
   ```

   หรือคอมไพล์บนเครื่องด้วย **XeLaTeX** (จำเป็นสำหรับภาษาไทย)

   ```bash
   cd docs && latexmk -xelatex requirements.tex
   ```

   ถ้ายังไม่มี LaTeX บน Debian/Ubuntu ติดตั้งได้ด้วยคำสั่งนี้

   ```bash
   sudo apt-get install texlive-xetex texlive-latex-extra texlive-fonts-recommended fonts-thai-tlwg latexmk
   ```

   ฟอนต์เริ่มต้นคือ Laksaman (จาก `fonts-thai-tlwg`) ถ้าต้องการใช้ TH Sarabun New ให้แก้บรรทัด `\setmainfont` ส่วนบน Overleaf ให้ตั้ง Compiler เป็น XeLaTeX และถ้าหาฟอนต์ไม่เจอ ให้อัปโหลดไฟล์ฟอนต์ขึ้นไปในโปรเจกต์
