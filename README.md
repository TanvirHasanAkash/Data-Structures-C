# Data-Structures-C

A collective implementation of different data structures using C.

## Layout

- `cmake/` — Shared CMake helpers (`DsModule.cmake`, `CompilerWarnings.cmake`, `Sanitizers.cmake`)
- `implementations/` — 14 domain folders (`linear`, `trees`, `heaps`, `hashing`, `graphs`,
  `strings`, `spatial`, `probabilistic`, `caches`, `concurrent`, `storage`, `succinct`,
  `persistent`, `distributed`) plus the disposable `_smoke_test/`
- `templates/module/` — Unbuilt copy-paste skeleton for new modules
- `docs/` — Manual workflow checklist (`ADDING_A_MODULE.md`), finalized module catalog
  ([`CATALOG.md`](docs/CATALOG.md)), and study order (`ROADMAP.md`)

## Build & Test

### With Ninja presets (recommended)

```sh
cmake --preset debug
cmake --build --preset debug --target ds_int_box_test
ctest --preset debug -R "^ds\.int_box$"
```

Available configure/build/test presets:

- `debug` — Debug + strict warnings + ASan/UBSan (auto-skipped if runtime libs are missing)
- `debug-no-san` — Debug + strict warnings without sanitizers (useful on MinGW/UCRT64)
- `release` — Release with tests and benchmarks enabled (`DS_BUILD_BENCHMARKS=ON`)
- `msvc-debug` / `msvc-release` — Windows MSVC Developer Prompt with Ninja

### With MinGW Makefiles (when Ninja is unavailable)

```sh
cmake -S . -B build/debug -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Debug
cmake --build build/debug --target ds_int_box_test
ctest --test-dir build/debug --output-on-failure -R "^ds\.int_box$"
```

To toggle individual domains, pass `-DDS_GROUP_<DOMAIN>=OFF` (for example,
`-DDS_GROUP_GRAPHS=OFF`). To fail on warnings, pass `-DDS_WARNINGS_AS_ERRORS=ON`.

## Module Catalog

| Module | Domain | Target | Header | Status |
| --- | --- | --- | --- | --- |
| *(none yet — add your first module using `templates/module/`)* | | | | |
