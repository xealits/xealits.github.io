compress() {
  sips --resampleWidth 800 -s format jpeg -s formatOptions 10 "$1" \
    --out "${1%.jpeg}-800w-compressed.jpeg"
}
