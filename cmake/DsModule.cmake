# DsModule.cmake
#
# Provides ds_add_module() so every data structure module needs
# only a short, declarative CMakeLists.txt (roughly 6-12 lines).
#
# Arguments:
#   NAME <name>           (required) Short snake_case module name.
#                         Creates:
#                           - library target : ds_<name>
#                           - alias target   : ds::<name>
#                           - test target    : ds_<name>_test   (CTest: ds.<name>)
#                           - bench target   : ds_<name>_bench
#   HEADER_ONLY           (optional flag) Build an INTERFACE library with no .c files.
#   SOURCES <files...>    (required unless HEADER_ONLY) Source files for the static library.
#   DEPS <targets...>     (optional) Other module targets to link, e.g. ds::other_module.
#   TEST_SOURCES <...>    (optional) Unit test source files (built when DS_BUILD_TESTS=ON).
#   BENCH_SOURCES <...>   (optional) Benchmark source files (built when DS_BUILD_BENCHMARKS=ON).
#
# Public headers live at:
#   <module_dir>/include/ds/<name>.h
# and are included from C code as:
#   #include <ds/<name>.h>
#
# Example:
#   ds_add_module(
#   	NAME my_module
#   	SOURCES src/my_module.c
#   	# DEPS ds::other_module
#   	TEST_SOURCES tests/test_my_module.c
#   	BENCH_SOURCES bench/bench_my_module.c
#   )

function(ds_add_module)
	set(options HEADER_ONLY)
	set(one_value_args NAME)
	set(multi_value_args SOURCES DEPS TEST_SOURCES BENCH_SOURCES)
	cmake_parse_arguments(DS_MOD "${options}" "${one_value_args}" "${multi_value_args}" ${ARGN})

	if(NOT DS_MOD_NAME)
		message(FATAL_ERROR "ds_add_module(): NAME argument is required in ${CMAKE_CURRENT_SOURCE_DIR}")
	endif()

	if(DS_MOD_UNPARSED_ARGUMENTS)
		message(FATAL_ERROR
			"ds_add_module(${DS_MOD_NAME}): unexpected arguments: ${DS_MOD_UNPARSED_ARGUMENTS}"
		)
	endif()

	set(_lib_target "ds_${DS_MOD_NAME}")
	set(_alias_target "ds::${DS_MOD_NAME}")

	if(DS_MOD_HEADER_ONLY)
		if(DS_MOD_SOURCES)
			message(FATAL_ERROR
				"ds_add_module(${DS_MOD_NAME}): HEADER_ONLY cannot be combined with SOURCES"
			)
		endif()

		# Header-only module: expose include/ and optional dependencies as INTERFACE.
		add_library("${_lib_target}" INTERFACE)
		target_include_directories("${_lib_target}" INTERFACE
			"$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
			"$<INSTALL_INTERFACE:include>"
		)

		if(DS_MOD_DEPS)
			target_link_libraries("${_lib_target}" INTERFACE ${DS_MOD_DEPS})
		endif()
	else()
		if(NOT DS_MOD_SOURCES)
			message(FATAL_ERROR
				"ds_add_module(${DS_MOD_NAME}): SOURCES is required unless HEADER_ONLY is set"
			)
		endif()

		# Compiled module: static library with collision-free public include path.
		add_library("${_lib_target}" STATIC ${DS_MOD_SOURCES})
		target_include_directories("${_lib_target}" PUBLIC
			"$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
			"$<INSTALL_INTERFACE:include>"
		)

		if(DS_MOD_DEPS)
			target_link_libraries("${_lib_target}" PUBLIC ${DS_MOD_DEPS})
		endif()

		ds_set_warnings("${_lib_target}")
		ds_enable_sanitizers("${_lib_target}")
	endif()

	# Alias target lets other modules and tests link cleanly with ds::<name>.
	add_library("${_alias_target}" ALIAS "${_lib_target}")

	# Optional unit test executable and CTest registration.
	if(DS_BUILD_TESTS AND DS_MOD_TEST_SOURCES)
		set(_test_target "ds_${DS_MOD_NAME}_test")
		add_executable("${_test_target}" ${DS_MOD_TEST_SOURCES})
		target_link_libraries("${_test_target}" PRIVATE "${_alias_target}")
		ds_set_warnings("${_test_target}")
		ds_enable_sanitizers("${_test_target}")

		add_test(NAME "ds.${DS_MOD_NAME}" COMMAND "${_test_target}")
	endif()

	# Optional benchmark executable (built only when DS_BUILD_BENCHMARKS=ON).
	if(DS_BUILD_BENCHMARKS AND DS_MOD_BENCH_SOURCES)
		set(_bench_target "ds_${DS_MOD_NAME}_bench")
		add_executable("${_bench_target}" ${DS_MOD_BENCH_SOURCES})
		target_link_libraries("${_bench_target}" PRIVATE "${_alias_target}")
		ds_set_warnings("${_bench_target}")
		ds_enable_sanitizers("${_bench_target}")
	endif()
endfunction()
