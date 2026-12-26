#include <ds/module.h>

#include <assert.h>

// Keep internal helpers private to this translation unit with `static`.
static void ds_MODULE_NAME_reset_internal(ds_MODULE_NAME_t *self)
{
	self->placeholder = 0;
}

void ds_MODULE_NAME_init(ds_MODULE_NAME_t *self)
{
	assert(self != nullptr);
	ds_MODULE_NAME_reset_internal(self);
}

void ds_MODULE_NAME_destroy(ds_MODULE_NAME_t *self)
{
	assert(self != nullptr);
	ds_MODULE_NAME_reset_internal(self);
}
