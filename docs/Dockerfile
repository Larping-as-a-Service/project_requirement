# ===== คอมไพล์เอกสาร requirements.tex ด้วย XeLaTeX ใน Docker =====
#
# ปกติใช้ผ่าน Makefile ที่ root ของ repo: make / make watch / make help
#
# วิธีที่ 1: build แล้วได้ไฟล์ PDF ออกมาเลย — ใช้ได้ทั้ง Linux / macOS / Windows
#   docker build -o docs/build docs
#   → ได้ไฟล์ docs/build/requirements.pdf
#
# วิธีที่ 2: สร้าง image ไว้ใช้ซ้ำ แล้ว mount โฟลเดอร์ docs เข้าไปคอมไพล์ (Linux / macOS)
#   docker build --target tex -t srs-latex docs
#   docker run --rm --user "$(id -u):$(id -g)" -v "$PWD/docs:/work" srs-latex

# ---------- Stage 1: เครื่องมือ LaTeX + ฟอนต์ไทย ----------
FROM ubuntu:24.04 AS tex

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      texlive-xetex \
      texlive-latex-recommended \
      texlive-latex-extra \
      texlive-fonts-recommended \
      fonts-thai-tlwg \
      fontconfig \
      latexmk \
 && rm -rf /var/lib/apt/lists/* \
 && fc-cache -f

# ให้รันด้วย user ใดก็ได้ (--user) โดยมีที่เขียน cache ของฟอนต์/LaTeX
ENV HOME=/tmp
WORKDIR /work

ENTRYPOINT ["latexmk", "-xelatex", "-interaction=nonstopmode", "-halt-on-error", "-outdir=build"]
CMD ["requirements.tex"]

# ---------- Stage 2: คอมไพล์เอกสาร ----------
FROM tex AS compile
COPY . /work
RUN latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build requirements.tex

# ---------- Stage 3: เหลือแค่ไฟล์ PDF (ใช้กับ docker build -o) ----------
FROM scratch AS pdf
COPY --from=compile /work/build/requirements.pdf /requirements.pdf
