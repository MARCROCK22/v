#include "@VMODROOT/c_struct_named_like_marker.h"

// The compiler uses the words `generic` and `unknown` for types that are still open.
struct C.generic {
	n int
}

struct C.unknown {
	n int
}

struct Box[T] {
	v T
}

fn id[T](x T) T {
	return x
}

fn last[T](xs []T) T {
	return xs[xs.len - 1]
}

fn test_c_struct_as_type_argument() {
	a := C.generic{
		n: 3
	}
	assert id(a).n == 3
	assert Box[C.generic]{a}.v.n == 3
	assert last([a, C.generic{
		n: 4
	}]).n == 4
	b := C.unknown{
		n: 5
	}
	assert id(b).n == 5
}
