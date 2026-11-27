# Photo Tools

A collection of photography-related command line utilities.

### Border

```text
Adds a border to an image, and, optionally, converts the image to a different
aspect ratio.

Usage: border [OPTIONS] FILE

Options:
  -c, --color COLOR
        Set color of the border.
        Default: white.
  -w, --width WIDTH
        Set minimal width of the border, as a percentage of the original
        height (if the new aspect ratio is wider than the original one)
        or the original width (if the new aspect ratio is taller than the
        original one).
        Default: 2.
  -r, --ratio RATIO
        Aspect ratio of the new image in the format wxh, for example: 2x3.
        Default: unchanged.
  -O, --output DIR
        Write the output image to DIR (default: current directory).
  -h, --help
        Show this help message.
```

### Collage

```text
Combines two images into a collage, separated and surrounded by a border.

Usage: collage [OPTIONS] FILE1 FILE2

Options:
  -o, --orientation ORIENTATION
        Set collage orientation: h (horizontal) or v (vertical).
        If orientation is not set, portrait images will result in a horizontal
        collage, and landscape images in a vertical one.
  -c, --color COLOR
        Set color of the border.
        Default: white.
  -w, --width WIDTH
        Set minimal width of the outer border, as a percentage of the original
        height (in case of a horizontal collage) or the original width (in case
        of a vertical one).
        Default: 2.
  -O, --output DIR
        Write the output image to DIR (default: current directory).
  -h, --help
        Show this help message.
```

### Websize

```text
Downscales an image to a web-friendly width while preserving aspect ratio.
Images at or below the requested width are ignored.

Usage: websize [OPTIONS] FILE

Options:
  -w, --width WIDTH
               Set maximum output width in pixels. Default: 1080
  -O, --output DIR
               Write the output image to DIR (default: current directory).
  -h, --help   Show this help message
```

Output directories must already exist; filenames are generated from the input images.

## Installation

Dependencies:

- ImageMagick (`magick`)
- Basic Calculator (`bc`) 

The scripts should be placed in a directory that is on your `$PATH`, and they should be executable. For example:

```shell
git clone https://github.com/hielke84/photo-tools.git
cd photo-tools
chmod +x bin/*
cp bin/* ~/bin
```

Then add the following to your `~/.bash_profile`, `~/.bashrc`, `~/.zshrc` or equivalent file:

```shell
export PATH="$HOME/bin:$PATH";
```

and restart your terminal.

## Tests

Run the smoke tests from the `test` directory:

```shell
cd test
./test.sh
bash ./test-websize.sh
```
