/* C-variadic acwm_error_* entry points for the Zig test stubs.
 *
 * The Zig stubs only provide non-variadic hooks. Zig 0.17.1's self-hosted
 * aarch64 backend (required for VaList) inverts conditional branches, so no
 * test code is compiled with it.
 */
#include <stdarg.h>
#include <stdbool.h>
#include <stdio.h>

extern void stub_acwm_error_impl(bool log, unsigned verbosity,
		const char *file, int line, const char *fmt,
		const char *message) __attribute__((weak));
extern void stub_acwm_error_untagged(unsigned verbosity, const char *fmt,
		const char *message) __attribute__((weak));

void acwm_error_impl(bool log, unsigned verbosity, const char *file, int line,
		const char *fmt, ...) __attribute__((weak));
void acwm_error_untagged(unsigned verbosity, const char *fmt, ...)
	__attribute__((weak));

void acwm_error_impl(bool log, unsigned verbosity, const char *file, int line,
		const char *fmt, ...) {
	char message[4096];
	va_list ap;
	va_start(ap, fmt);
	const int n = vsnprintf(message, sizeof(message), fmt, ap);
	va_end(ap);
	if (n < 0) {
		return;
	}
	if (stub_acwm_error_impl) {
		stub_acwm_error_impl(log, verbosity, file, line, fmt, message);
	}
}

void acwm_error_untagged(unsigned verbosity, const char *fmt, ...) {
	char message[4096];
	va_list ap;
	va_start(ap, fmt);
	const int n = vsnprintf(message, sizeof(message), fmt, ap);
	va_end(ap);
	if (n < 0) {
		return;
	}
	if (stub_acwm_error_untagged) {
		stub_acwm_error_untagged(verbosity, fmt, message);
	}
}
