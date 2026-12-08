# Task runner for OpenSCAD. Install just: https://github.com/casey/just
set shell := ["bash", "-uc"]

default:
    @just --list

# Configure and build the desktop binary into build/.
build:
    cmake -B build -DCMAKE_BUILD_TYPE=Release -DEXPERIMENTAL=1
    cmake --build build -j"$(nproc)"

# Run the built binary.
run:
    ./build/openscad

# Run the regression tests.
test:
    ctest --test-dir build --output-on-failure -j"$(nproc)"

# Remove the build directory.
clean:
    cmake -E remove_directory build
