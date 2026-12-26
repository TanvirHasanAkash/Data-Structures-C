# CompilerWarnings.cmake
#
# Provides ds_set_warnings(<target>) to apply strict, consistent C warnings
# across GCC, Clang, and MSVC without repeating flags in every module file.

function(ds_set_warnings target)
	# INTERFACE (header-only) libraries do not compile any source files, so
	# attaching PRIVATE compiler flags to them would be a CMake error.
	get_target_property(_ds_target_type "${target}" TYPE)
	if(_ds_target_type STREQUAL "INTERFACE_LIBRARY")
		return()
	endif()

	if(MSVC)
		# /W4 enables strong warnings; /permissive- enforces standard conformance.
		target_compile_options("${target}" PRIVATE
			/W4
			/permissive-
		)

		if(DS_WARNINGS_AS_ERRORS)
			target_compile_options("${target}" PRIVATE /WX)
		endif()
	else()
		# GCC and Clang strict warning set for hand-written C23 code.
		# -Wconversion / -Wsign-conversion catch subtle integer bugs early.
		# -Wshadow catches accidental variable shadowing.
		# -Wstrict-prototypes catches non-prototype function declarations.
		target_compile_options("${target}" PRIVATE
			-Wall
			-Wextra
			-Wpedantic
			-Wconversion
			-Wsign-conversion
			-Wshadow
			-Wstrict-prototypes
		)

		if(DS_WARNINGS_AS_ERRORS)
			target_compile_options("${target}" PRIVATE -Werror)
		endif()
	endif()
endfunction()
