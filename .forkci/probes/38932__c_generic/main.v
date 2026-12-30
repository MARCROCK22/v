module main

#include "@VMODROOT/h.h"

struct C.generic {
	n int
}

fn id[T](x T) T {
	return x
}

fn main() {
	x := C.generic{
		n: 3
	}
	println(x.n)
	println(id(x).n)
}
