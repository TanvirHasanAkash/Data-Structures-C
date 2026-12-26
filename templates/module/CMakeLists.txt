# Copy-paste skeleton for a new module.
# Replace every occurrence of MODULE_NAME with your module's snake_case name.
ds_add_module(
	NAME MODULE_NAME
	# HEADER_ONLY
	SOURCES src/MODULE_NAME.c
	# DEPS ds::other_module
	TEST_SOURCES tests/test_MODULE_NAME.c
	BENCH_SOURCES bench/bench_MODULE_NAME.c
)
