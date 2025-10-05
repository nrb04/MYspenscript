#!/bin/bash

# Simple image-to-text converter using Tesseract OCR
# Usage: ./img2text.sh <image_file>
# Supports common formats like PNG, JPG, TIFF; outputs to stdout
# sudo apt update && sudo apt install tesseract-ocr

if [ $# -ne 1 ]; then
    echo "Usage: $0 <image_file>"
    exit 1
fi

image_file="$1"
if [ ! -f "$image_file" ]; then
    echo "Error: File '$image_file' not found."
    exit 1
fi

base_name="${image_file%.*}"
tesseract "$image_file" "$base_name" -l eng  # -l eng for English; change as needed (e.g., -l fra for French)

if [ -f "$base_name.txt" ]; then
    cat "$base_name.txt"
    rm "$base_name.txt"  # Clean up temp file
else
    echo "Error: OCR failed. Check if Tesseract is installed and the image is readable."
    exit 1
fi
