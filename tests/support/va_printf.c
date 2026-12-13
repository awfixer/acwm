/* printf/execl interception for the main-runtime test stub. */
#include <stdarg.h>
#include <stdio.h>

extern int stub_printf(const char *fmt, const char *message)
	__attribute__((weak));
extern int stub_execl(const char *path, const char *arg0)
	__attribute__((weak));

int printf(const char *fmt, ...) {
	char message[4096];
	va_list ap;
	va_start(ap, fmt);
	const int n = vsnprintf(message, sizeof(message), fmt, ap);
	va_end(ap);
	if (stub_printf) {
		return stub_printf(fmt, n < 0 ? "" : message);
	}
	return n;
}

int execl(const char *path, const char *arg0, ...) {
	if (stub_execl) {
		return stub_execl(path, arg0);
	}
	return -1;
}
