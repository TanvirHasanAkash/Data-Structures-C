# Sanitizers.cmake
#
# Probes once at configure time whether AddressSanitizer and UndefinedBehaviorSanitizer
# can both compile AND link on the active non-MSVC toolchain, then provides
# ds_enable_sanitizers(<target>).
#
# Checking compile + link (instead of only a compiler flag) prevents silent
# configure success followed by link failures on toolchains like MinGW/UCRT64
# that do not ship libasan / libubsan.

include(CheckCSourceCompiles)
include(CMakePushCheckState)

# Cache the probe result across calls to ds_enable_sanitizers().
set(_DS_SANITIZERS_ACTIVE OFF)

if(DS_ENABLE_SANITIZERS)
    if(MSVC)
        message(STATUS "DS sanitizers: skipped on MSVC (use the debug-no-san or msvc-debug preset)")
    else()
        cmake_push_check_state(RESET)
        set(CMAKE_REQUIRED_FLAGS "-fsanitize=address,undefined -fno-omit-frame-pointer")
        set(CMAKE_REQUIRED_LINK_OPTIONS "-fsanitize=address,undefined")

        check_c_source_compiles(
            "int main(void) { return 0; }"
            DS_HAS_ASAN_UBSAN
        )
        cmake_pop_check_state()

        if(DS_HAS_ASAN_UBSAN)
            set(_DS_SANITIZERS_ACTIVE ON)
            message(STATUS "DS sanitizers: ASan + UBSan enabled")
        else()
            message(STATUS
                "DS sanitizers: ASan + UBSan not supported or missing runtime libraries "
                "on this toolchain; continuing without sanitizers (you can also use the "
                "debug-no-san preset)"
            )
        endif()
    endif()
else()
    message(STATUS "DS sanitizers: disabled (DS_ENABLE_SANITIZERS=OFF)")
endif()

function(ds_enable_sanitizers target)
    if(NOT _DS_SANITIZERS_ACTIVE)
        return()
    endif()

    # Header-only INTERFACE targets are not compiled directly; tests and
    # benchmarks that link them receive sanitizer flags on their own targets.
    get_target_property(_ds_target_type "${target}" TYPE)
    if(_ds_target_type STREQUAL "INTERFACE_LIBRARY")
        return()
    endif()

    # Instrument this target's object files and propagate linker flags so any
    # executable linking a sanitized static library links the runtime too.
    target_compile_options("${target}" PRIVATE
        -fsanitize=address,undefined
        -fno-omit-frame-pointer
    )
    target_link_options("${target}" PUBLIC
        -fsanitize=address,undefined
    )
endfunction()
