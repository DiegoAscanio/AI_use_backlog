all: index.html

index.html: README.md
	pandoc $< -s --math-method=katex -o $@

.PHONY: all
