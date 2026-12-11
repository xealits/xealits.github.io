PORT ?= 4000

serve_local:
	bundle exec jekyll serve --livereload --trace --port $(PORT)

%-800w-10compressed.jpeg: %.jpeg
	sips --resampleWidth 800 -s format jpeg -s formatOptions 10 $< --out $@

%-800w-50compressed.jpeg: %.jpeg
	sips --resampleWidth 800 -s format jpeg -s formatOptions 50 $< --out $@
