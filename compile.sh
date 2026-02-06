#!/bin/bash
# Compile LaTeX resume using Docker

set -e

# Default to compiling all .tex files in current directory
TARGET="$1"

# Build Docker image if not already built
if ! docker images | grep -q "resume-latex"; then
    echo "Building Docker image..."
    docker build -t resume-latex .
fi

# Run compilation
if [ -n "$TARGET" ]; then
    echo "Compiling $TARGET..."
    docker run --rm -v "$(pwd):/workspace" resume-latex xelatex -interaction=nonstopmode "$TARGET"
else
    echo "Compiling all .tex files in current directory..."
    docker run --rm -v "$(pwd):/workspace" resume-latex sh -c 'for file in *.tex; do xelatex -interaction=nonstopmode "$file"; done'
fi

echo "Compilation complete."