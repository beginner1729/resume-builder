# Docker image for LaTeX resume compilation
FROM ubuntu:22.04

# Install minimal LaTeX with XeLaTeX and required font packages
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    texlive-xetex \
    texlive-fonts-extra \
    latexmk \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /workspace

# Default command: compile all .tex files in the current directory
CMD ["sh", "-c", "for file in *.tex; do xelatex -interaction=nonstopmode \"$file\"; done"]