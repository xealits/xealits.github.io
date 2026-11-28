compress10() {
  sips --resampleWidth 800 -s format jpeg -s formatOptions 10 "$1" \
    --out "${1%.jpeg}-800w-10compressed.jpeg"
  ls -lh "$1" "${1%.jpeg}-800w-10compressed.jpeg"
}

compress20() {
  sips --resampleWidth 800 -s format jpeg -s formatOptions 20 "$1" \
    --out "${1%.jpeg}-800w-20compressed.jpeg"
  ls -lh "$1" "${1%.jpeg}-800w-20compressed.jpeg"
}

compress50() {
  sips --resampleWidth 800 -s format jpeg -s formatOptions 50 "$1" \
    --out "${1%.jpeg}-800w-50compressed.jpeg"
  ls -lh "$1" "${1%.jpeg}-800w-50compressed.jpeg"
}

compress() {
  compress50 "$@"
}
