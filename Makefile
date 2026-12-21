CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3775-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3775 demo
grafico:
	./bin/ara3775 grafico assets/grafico.svg
serve:
	./bin/ara3775 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3775 demo
	./bin/ara3775 grafico /tmp/ara3775-grafico.svg
	diff assets/grafico.svg /tmp/ara3775-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3775-bin
clean:
	rm -f bin/ara3775-bin
