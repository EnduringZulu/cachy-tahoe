.PHONY: install uninstall apply apply-light test preview clean

install:
	./scripts/install.sh

uninstall:
	./scripts/uninstall.sh

apply:
	./scripts/apply-theme.sh dark

apply-light:
	./scripts/apply-theme.sh light

test:
	./tests/smoke.sh

preview:
	./scripts/preview.sh

clean:
	rm -f previews/desktop-*.png
