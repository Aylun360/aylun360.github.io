PAGES=$(wildcard pages/*.html)
ASSETS=$(wildcard assets/*)

all: public $(subst pages/,public/,$(PAGES))

public: $(ASSETS)
	mkdir -p public
	cp -r $? public/
	touch public

public/%.html: pages/%.html layout/before.html layout/after.html
	./scripts/buildpage.sh pages/$*.html

clean:
	rm -rf public/
	
test: all
	python3 -m http.server --directory public 8000

.PHONY: all clean test
