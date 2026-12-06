# ===== คอมไพล์เอกสาร requirements.tex ด้วย XeLaTeX ใน Docker =====
# Build:  docker build -t srs-latex docs
# Run:    docker run --rm --user "$(id -u):$(id -g)" -v "$PWD/docs:/work" srs-latex
# ผลลัพธ์: docs/build/requirements.pdf

FROM ubuntu:24.04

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
