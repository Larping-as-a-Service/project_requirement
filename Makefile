# ===== คอมไพล์เอกสาร requirements.tex ด้วย Docker =====
# ใช้งาน:  make         → ได้ไฟล์ docs/build/requirements.pdf
#          make help    → ดูคำสั่งทั้งหมด

DOCKER     ?= docker
DOCS       := docs
OUT        := $(DOCS)/build
PDF        := $(OUT)/requirements.pdf
IMAGE      ?= srs-latex
DOCKERFILE ?= $(DOCS)/Dockerfile
# ใส่ option เพิ่มให้ docker build ได้ เช่น make BUILD_FLAGS="--no-cache"
BUILD_FLAGS ?=

UID := $(shell id -u 2>/dev/null || echo 1000)
GID := $(shell id -g 2>/dev/null || echo 1000)

SOURCES := $(DOCS)/requirements.tex $(wildcard $(DOCS)/config/*.tex $(DOCS)/sections/*.tex)

.DEFAULT_GOAL := pdf
.PHONY: pdf image watch shell clean distclean help

pdf: $(PDF) ## คอมไพล์เป็น PDF ด้วย Docker (ค่าเริ่มต้น)

$(PDF): $(SOURCES) $(DOCKERFILE)
	$(DOCKER) build $(BUILD_FLAGS) -f $(DOCKERFILE) -o $(OUT) $(DOCS)
	@echo "✔ ได้ไฟล์ $(PDF)"

image: ## สร้าง image LaTeX ไว้ใช้กับ watch / shell
	$(DOCKER) build $(BUILD_FLAGS) -f $(DOCKERFILE) --target tex -t $(IMAGE) $(DOCS)

watch: image ## คอมไพล์ใหม่อัตโนมัติทุกครั้งที่บันทึกไฟล์ (กด Ctrl+C เพื่อหยุด)
	$(DOCKER) run --rm -it --user $(UID):$(GID) -v "$(CURDIR)/$(DOCS):/work" $(IMAGE) -pvc -view=none requirements.tex

shell: image ## เข้า shell ใน container ที่มี LaTeX
	$(DOCKER) run --rm -it --user $(UID):$(GID) -v "$(CURDIR)/$(DOCS):/work" --entrypoint bash $(IMAGE)

clean: ## ลบไฟล์ที่คอมไพล์แล้ว (docs/build)
	rm -rf $(OUT)

distclean: clean ## ลบไฟล์ที่คอมไพล์แล้วและ image LaTeX
	-$(DOCKER) rmi $(IMAGE)

help: ## แสดงคำสั่งทั้งหมด
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  make %-10s %s\n", $$1, $$2}'
