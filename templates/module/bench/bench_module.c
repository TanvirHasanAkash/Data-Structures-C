#include <ds/module.h>

#include <stdio.h>
#include <time.h>

static double elapsed_seconds(struct timespec start, struct timespec end)
{
	double sec = (double)(end.tv_sec - start.tv_sec);
	double nsec = (double)(end.tv_nsec - start.tv_nsec) / 1e9;
	return sec + nsec;
}

int main(void)
{
	const int iterations = 100000;
	ds_MODULE_NAME_t instance;

	struct timespec start = {0};
	struct timespec end = {0};
	(void)timespec_get(&start, TIME_UTC);

	for (int i = 0; i < iterations; ++i)
	{
		ds_MODULE_NAME_init(&instance);
		ds_MODULE_NAME_destroy(&instance);
	}

	(void)timespec_get(&end, TIME_UTC);
	printf(
		"ds_MODULE_NAME benchmark: %d iterations in %.6f s\n",
		iterations,
		elapsed_seconds(start, end)
	);
	
	return 0;
}
