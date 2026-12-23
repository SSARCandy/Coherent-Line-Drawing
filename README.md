# Coherent Line Drawing

[![C/C++ CI](https://github.com/SSARCandy/Coherent-Line-Drawing/workflows/C/C++%20CI/badge.svg)](https://github.com/SSARCandy/Coherent-Line-Drawing/actions)
[![Build Status](https://travis-ci.org/SSARCandy/Coherent-Line-Drawing.svg?branch=master)](https://travis-ci.org/SSARCandy/Coherent-Line-Drawing)
[![codecov](https://codecov.io/gh/SSARCandy/Coherent-Line-Drawing/branch/master/graph/badge.svg)](https://codecov.io/gh/SSARCandy/Coherent-Line-Drawing)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://github.com/SSARCandy/Coherent-Line-Drawing/blob/master/LICENSE)


This project implemented a non-photorealistic rendering technique presented by Kang et al, that can automatically generates a line drawing from a photograph. This project provide an easy-to-use, real-time interactive graphic user interface system.


- [Original academic paper](http://citeseerx.ist.psu.edu/viewdoc/download?doi=10.1.1.108.559&rep=rep1&type=pdf)
- [Introduction in Chinese](https://ssarcandy.tw/2017/06/26/Coherent-Line-Drawing/)

![demo](./demo/4.jpg)

## WebGL Version (run in browser)

**[Live demo](https://ssarcandy.github.io/Coherent-Line-Drawing/webgl/)** — a GPU port of the full pipeline running entirely in the browser, no installation required. Every stage runs as a WebGL2 fragment shader, so all parameters update in real time. See [`webgl/`](./webgl/) for details.

## Workflow (Youtube)

<a href="http://www.youtube.com/watch?feature=player_embedded&v=48fTXKUTM-8
" target="_blank"><img src="http://img.youtube.com/vi/48fTXKUTM-8/0.jpg" 
alt="Coherent Line Drawing" width="800" border="10" /></a>


## Build

### Requirement

- C++ 17
- CMake
- OpenCV 4 or later
- WxWidget 3 (not required for cmd application)
- Boost (not required for gui application)

_If you prefer C++ 11 version, there is a branch called [cpp11](https://github.com/SSARCandy/Coherent-Line-Drawing/tree/cpp11), the function is equivalent._  

It should work fine in Windows/Linux/MacOS. Install the dependencies:

```sh
# macOS (Intel / Apple Silicon)
$ brew install cmake opencv wxwidgets boost
# Ubuntu 24.04
$ sudo apt-get install g++ cmake libopencv-dev libwxgtk3.2-dev libboost-all-dev
# Windows (add -DCMAKE_TOOLCHAIN_FILE=<vcpkg>/scripts/buildsystems/vcpkg.cmake to the first cmake command below)
$ vcpkg install opencv4 wxwidgets boost-program-options
```

Then build with CMake. If wxWidgets or Boost is missing, the GUI or the command line application is skipped:

```sh
$ cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
$ cmake --build build --config Release
```

I also provided some scripts that can use in Linux/MacOS:

```sh
# Usage: build.sh [options]
# Options:
#   -c, --clean       Clean build
#   -d, --debug       Build with debug mode
#   -j, --jobs        Use N cores to build
$ ./build.sh

# Usage: linter.sh [options]
# Check code style
# Options:
#   -i                In-place format
$ ./linter.sh
```

### Command Line Version

I provide another command line application that can directly use without graphic interface, the entry point is `src/cmd.cpp`. The options is list as following, also you can refer to `./test.sh` to see how to use:

```sh
# Coherent-Line-Drawing Options:
#   -h [ --help ]            Help message
#   -s [ --src ] arg         Source image path
#   -o [ --output ] arg      Output image path
#   --ETF_kernel arg (=5)    ETF kernel size
#   --ETF_iter arg (=1)      Refining n times ETF
#   --CLD_iter arg (=1)      Iterate n times FDoG
#   --sigma_c arg (=1)       Line width
#   --sigma_m arg (=3)       Degree of coherence
#   --rho arg (=0.997)       Noise
#   --tau arg (=0.8)         Thresholding
```

### Docker (Command Line Version)

No dependencies needed except Docker. The current directory is mounted to `/data`, so use paths relative to it:

```sh
$ docker build -t coherent-line-drawing .
$ docker run --rm -v "${PWD}:/data" coherent-line-drawing -s data/fingerprint.jpg -o output.png
```

### Pre-Build GUI Version

You can download pre-build version at [here](https://github.com/SSARCandy/Coherent-Line-Drawing/releases).  
Including Windows and macOS versions.

**Screenshots**

![demo](./demo/1.jpg)
![demo](./demo/2.jpg)
![demo](./demo/3.jpg)
