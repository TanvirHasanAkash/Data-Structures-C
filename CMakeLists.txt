cmake_minimum_required(VERSION 3.21)

project(ds_c LANGUAGES C)

# ------------------------------------------------------------------------------
# Global C23 language settings
# Enforcing strict ISO C23 without compiler extensions keeps modules portable
# across GCC, Clang, and MSVC.
# ------------------------------------------------------------------------------
set(CMAKE_C_STANDARD 23)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

# Export a single unified compile_commands.json in the build directory for clangd.
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# ------------------------------------------------------------------------------
# Top-level build options
# Override any of these on the command line (e.g. -DDS_BUILD_BENCHMARKS=ON)
# or inside CMakePresets.json / CMakeUserPresets.json.
# ------------------------------------------------------------------------------
option(DS_BUILD_TESTS "Build module unit tests and register them with CTest" ON)
option(DS_BUILD_BENCHMARKS "Build module benchmark executables" OFF)
option(DS_ENABLE_SANITIZERS "Enable ASan and UBSan on supported non-MSVC toolchains" ON)
option(DS_WARNINGS_AS_ERRORS "Treat compiler warnings as errors (-Werror / /WX)" OFF)

# ------------------------------------------------------------------------------
# Per-domain toggles
# Disable any domain you do not want to configure or build right now.
# ------------------------------------------------------------------------------
option(DS_GROUP_CACHES        "Build modules under implementations/caches"        ON)
option(DS_GROUP_CONCURRENT    "Build modules under implementations/concurrent"    ON)
option(DS_GROUP_DISTRIBUTED   "Build modules under implementations/distributed"   ON)
option(DS_GROUP_GRAPHS        "Build modules under implementations/graphs"        ON)
option(DS_GROUP_HASHING       "Build modules under implementations/hashing"       ON)
option(DS_GROUP_HEAPS         "Build modules under implementations/heaps"         ON)
option(DS_GROUP_LINEAR        "Build modules under implementations/linear"        ON)
option(DS_GROUP_PERSISTENT    "Build modules under implementations/persistent"    ON)
option(DS_GROUP_PROBABILISTIC "Build modules under implementations/probabilistic" ON)
option(DS_GROUP_SPATIAL       "Build modules under implementations/spatial"       ON)
option(DS_GROUP_STORAGE       "Build modules under implementations/storage"       ON)
option(DS_GROUP_STRINGS       "Build modules under implementations/strings"       ON)
option(DS_GROUP_SUCCINCT      "Build modules under implementations/succinct"      ON)
option(DS_GROUP_TREES         "Build modules under implementations/trees"         ON)

# ------------------------------------------------------------------------------
# Load repository CMake helpers
# ------------------------------------------------------------------------------
list(APPEND CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake")

include(CompilerWarnings)
include(Sanitizers)
include(DsModule)

# Enable CTest discovery when tests are turned on.
if(DS_BUILD_TESTS)
    enable_testing()
endif()

# Explicitly enter the implementations tree (no automatic directory scanning).
add_subdirectory(implementations)
