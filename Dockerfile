# ===== คอมไพล์เอกสาร src/requirements.tex ด้วย XeLaTeX ใน Docker =====
#
# ปกติใช้ผ่าน Makefile:  make / make watch / make help
#
# ใช้ docker ตรง ๆ (รันที่ root ของ repo) — ใช้ได้ทั้ง Linux / macOS / Windows
#   docker build -o build .
#   → ได้ไฟล์ build/requirements.pdf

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

# ใช้กับ make watch / make shell: mount src/ ไว้ที่ /work และ build/ ไว้ที่ /work/build
ENTRYPOINT ["latexmk", "-xelatex", "-interaction=nonstopmode", "-halt-on-error", "-outdir=build"]
CMD ["requirements.tex"]

# ---------- Stage 2: คอมไพล์เอกสาร ----------
FROM tex AS compile
COPY src/ /work/
RUN latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build requirements.tex

# ---------- Stage 3: เหลือแค่ไฟล์ PDF (ใช้กับ docker build -o) ----------
FROM scratch AS pdf
COPY --from=compile /work/build/requirements.pdf /requirements.pdf
