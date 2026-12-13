/* C-variadic entry points for the Zig util port.
 *
 * Zig 0.17.1 cannot lower std.lang.VaList with LLVM on aarch64, and its
 * self-hosted backend miscompiles control flow there. Format here and hand
 * Zig a plain NUL-terminated message.
 */
#include <stdarg.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void die_msg(const char *message, bool needs_perror)
	__attribute__((noreturn));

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
	const bool needs_perror = fmt[0] != '\0' && fmt[strlen(fmt) - 1] == ':';
	die_msg(message, needs_perror);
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
