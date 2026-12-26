CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4570-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4570 demo
grafico:
	./bin/ara4570 grafico assets/grafico.svg
serve:
	./bin/ara4570 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4570 demo
	./bin/ara4570 grafico /tmp/ara4570-grafico.svg
	diff assets/grafico.svg /tmp/ara4570-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4570-bin
clean:
	rm -f bin/ara4570-bin
