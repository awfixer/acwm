/* Variadic wl_resource_post_event stub for the xdg-output test. */
#include <stdarg.h>
#include <stdint.h>

struct wl_resource;

extern struct wl_resource *stub_wl_output_resource;
extern int stub_output_done_calls;
extern int stub_pos_calls;
extern int32_t stub_lx;
extern int32_t stub_ly;
extern int stub_size_calls;
extern int32_t stub_lw;
extern int32_t stub_lh;
extern int stub_done_calls;
extern int stub_name_calls;
extern int stub_desc_calls;
extern const uint32_t stub_op_logical_position;
extern const uint32_t stub_op_logical_size;
extern const uint32_t stub_op_done;
extern const uint32_t stub_op_name;
extern const uint32_t stub_op_description;

void wl_resource_post_event(struct wl_resource *r, uint32_t opcode, ...) {
	if (r == stub_wl_output_resource) {
		stub_output_done_calls += 1;
		return;
	}

	va_list ap;
	va_start(ap, opcode);
	if (opcode == stub_op_logical_position) {
		stub_pos_calls += 1;
		stub_lx = va_arg(ap, int32_t);
		stub_ly = va_arg(ap, int32_t);
	} else if (opcode == stub_op_logical_size) {
		stub_size_calls += 1;
		stub_lw = va_arg(ap, int32_t);
		stub_lh = va_arg(ap, int32_t);
	} else if (opcode == stub_op_done) {
		stub_done_calls += 1;
	} else if (opcode == stub_op_name) {
		stub_name_calls += 1;
	} else if (opcode == stub_op_description) {
		stub_desc_calls += 1;
	}
	va_end(ap);
}
