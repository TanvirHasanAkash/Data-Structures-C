#include <ds/module.h>

#include <assert.h>
#include <stdio.h>

int main(void)
{
	ds_MODULE_NAME_t instance;
	ds_MODULE_NAME_init(&instance);
	assert(instance.placeholder == 0);

	ds_MODULE_NAME_destroy(&instance);

	puts("ds_MODULE_NAME tests passed");
	return 0;
}
