# Resume Builder with LaTeX and Docker

This project provides a Dockerized LaTeX environment for compiling resume templates from [Rover Resume](https://github.com/subidit/rover-resume).

## Templates

Three templates are available in the `templates/` directory:

1. `base.tex` - Simple, clean template
2. `fancy.tex` - Feature-rich template with Inter font and colors
3. `milky.tex` - Elegant template with Alegreya font

## Quick Start

1. **Copy a template** to the project root:
   ```bash
   cp templates/fancy.tex my-resume.tex
   ```

2. **Edit** `my-resume.tex` with your own information.

3. **Compile** using Docker:
   ```bash
   ./compile.sh my-resume.tex
   ```
   Or compile all `.tex` files in the current directory:
   ```bash
   ./compile.sh
   ```

4. **Find the PDF** output with the same name as your `.tex` file.

## Requirements

- Docker installed and running
- No LaTeX installation needed

## How It Works

The `Dockerfile` uses the full TeX Live image with additional font packages (Inter, Alegreya). The `compile.sh` script builds the Docker image (once) and runs `xelatex` to compile your LaTeX files.

## Customization

- Edit the `Dockerfile` to add additional LaTeX packages if needed
- The compilation uses XeLaTeX engine for TrueType font support
- Output files (`.pdf`, `.log`, `.aux`, `.out`) are created in the same directory as the `.tex` file

## License

The templates are from Rover Resume (see original license).