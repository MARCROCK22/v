import os

#include <errno.h>

fn C.memcmp(a voidptr, b voidptr, size usize) int

fn main() {
	args := &os.args
	println(args.len > 0)
	p := &C.errno
	println(unsafe { *p } >= 0)
	println(C.memcmp(&os.args, &os.args, 8))
}
