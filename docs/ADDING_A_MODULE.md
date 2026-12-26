# Adding a Module

Follow this manual checklist whenever you add a new data structure.

## 1. Copy the template

Duplicate `templates/module/` into the matching domain directory under `implementations/`:

```text
implementations/<domain>/<module_name>/
```

Use an unnumbered, semantic `snake_case` name for `<module_name>`. Study order lives in
`docs/ROADMAP.md`, not in directory names.

## 2. Rename files and symbols

Inside `implementations/<domain>/<module_name>/`:

1. Rename `include/ds/module.h` to `include/ds/<module_name>.h`.
2. Rename `src/module.c` to `src/<module_name>.c`.
3. Rename `tests/test_module.c` to `tests/test_<module_name>.c`.
4. Rename `bench/bench_module.c` to `bench/bench_<module_name>.c` (or delete `bench/` if unused).
5. Replace `ds/module.h` includes with `ds/<module_name>.h`.
6. Replace every `MODULE_NAME` placeholder with `<module_name>`.
7. Keep internal helper functions in `.c` files marked `static`.

For a **header-only** module, uncomment `HEADER_ONLY` and remove the `SOURCES` line in the
module's `CMakeLists.txt`.

To **depend on another module**, uncomment `DEPS` and list its alias target, for example:

```cmake
DEPS ds::other_module
```

## 3. Register it explicitly

Open `implementations/<domain>/CMakeLists.txt` and add one line:

```cmake
add_subdirectory(<module_name>)
```

There is no automatic directory scanning; a module builds only when explicitly listed here.

## 4. Configure, build, and test just that module

Using Ninja presets:

```sh
cmake --preset debug
cmake --build --preset debug --target ds_<module_name>_test
ctest --preset debug -R "^ds\.<module_name>$"
```

If Ninja is not installed (for example, MSYS2/MinGW using `mingw32-make`):

```sh
cmake -S . -B build/debug -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Debug
cmake --build build/debug --target ds_<module_name>_test
ctest --test-dir build/debug --output-on-failure -R "^ds\.<module_name>$"
```

To build benchmarks in Release mode:

```sh
cmake --preset release
cmake --build --preset release --target ds_<module_name>_bench
```

## 5. Remove the smoke test (first time only)

Once your first real module compiles and passes CTest:

1. Delete the `implementations/_smoke_test/` directory.
2. Delete the `add_subdirectory(_smoke_test)` line from `implementations/CMakeLists.txt`.
