/* C-variadic entry points for the Zig log port.
 *
 * Zig 0.17.1 cannot lower std.lang.VaList with LLVM on aarch64, and its
 * self-hosted backend miscompiles control flow there. Keep the variadic ABI
 * here, format once, and hand Zig a plain NUL-terminated message.
 */
#include <stdarg.h>
#include <stdbool.h>
#include <stdio.h>

void acwm_error_impl_msg(bool log, int verbosity, const char *file, int line,
                         const char *message);
void acwm_error_untagged_msg(int verbosity, const char *message);

void acwm_error_impl(bool log, int verbosity, const char *file, int line,
                     const char *fmt, ...) {
	char message[4096];
	va_list ap;
	va_start(ap, fmt);
	const int n = vsnprintf(message, sizeof(message), fmt, ap);
	va_end(ap);
	if (n < 0) {
		return;
	}
	acwm_error_impl_msg(log, verbosity, file, line, message);
}

void acwm_error_untagged(int verbosity, const char *fmt, ...) {
	char message[4096];
	va_list ap;
	va_start(ap, fmt);
	const int n = vsnprintf(message, sizeof(message), fmt, ap);
	va_end(ap);
	if (n < 0) {
		return;
	}
	acwm_error_untagged_msg(verbosity, message);
}
