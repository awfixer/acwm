/* Variadic sd-bus stubs for the tray test. */
#include <stdarg.h>
#include <stddef.h>
#include <string.h>

extern const char *stub_read_string;
extern int stub_call_async_calls;

int sd_bus_call_method_async(void *b, void *s, const char *d, const char *p,
		const char *i, const char *m, const void *cb, void *u,
		const char *sig, ...) {
	(void)b;
	(void)s;
	(void)d;
	(void)p;
	(void)i;
	(void)m;
	(void)cb;
	(void)u;
	(void)sig;
	stub_call_async_calls += 1;
	return 0;
}

int sd_bus_message_read(void *m, const char *types, ...) {
	(void)m;
	if (stub_read_string != NULL && strcmp(types, "s") == 0) {
		va_list ap;
		va_start(ap, types);
		const char **out = va_arg(ap, const char **);
		va_end(ap);
		*out = stub_read_string;
	}
	return 1;
}

int sd_bus_message_append(void *m, const char *t, ...) {
	(void)m;
	(void)t;
	return 0;
}
