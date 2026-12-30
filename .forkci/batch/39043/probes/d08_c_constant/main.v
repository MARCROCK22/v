#include <errno.h>
#include <stdio.h>

fn C.fflush(voidptr) int

fn main() {
	p := unsafe { &C.errno }
	println(*p >= 0)
	e := C.EOF
	println(e)
}
