/* C-variadic die/string_printf for the Zig test stubs. */
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>

extern void stub_die(const char *fmt, const char *message)
	__attribute__((weak, noreturn));

__attribute__((noreturn))
void die(const char *fmt, ...) {
	char message[4096];
	va_list ap;
	va_start(ap, fmt);
	const int n = vsnprintf(message, sizeof(message), fmt, ap);
	va_end(ap);
	if (n < 0) {
		message[0] = '\0';
	}
	if (stub_die) {
		stub_die(fmt, message);
	}
	abort();
}

char *string_printf(const char *fmt, ...) {
	va_list ap;
	va_start(ap, fmt);
	va_list copy;
	va_copy(copy, ap);
	const int len = vsnprintf(NULL, 0, fmt, ap);
	va_end(ap);
	if (len < 0) {
		va_end(copy);
		return NULL;
	}
	char *out = malloc((size_t)len + 1);
	if (out == NULL) {
		va_end(copy);
		return NULL;
	}
	vsnprintf(out, (size_t)len + 1, fmt, copy);
	va_end(copy);
	return out;
}
