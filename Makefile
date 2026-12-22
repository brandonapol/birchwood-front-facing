.PHONY: build dev clean help

SSG ?= .rattle-ssg/bin/rattle_ssg

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-10s %s\n", $$1, $$2}'

$(SSG): fetch-ssg.sh
	./fetch-ssg.sh

build: clean $(SSG) ## Generate the site into dist
	$(SSG) site dist

dev: build ## Build and serve on http://localhost:8000
	python3 -m http.server 8000 --directory dist

clean: ## Remove the generated site
	rm -rf dist
