CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4968-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4968 demo
grafico:
	./bin/ara4968 grafico assets/grafico.svg
serve:
	./bin/ara4968 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4968 demo
	./bin/ara4968 grafico /tmp/ara4968-grafico.svg
	diff assets/grafico.svg /tmp/ara4968-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4968-bin
clean:
	rm -f bin/ara4968-bin
