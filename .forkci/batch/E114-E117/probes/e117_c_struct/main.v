#include "@VMODROOT/unknown_item.h"

struct C.unknown_item {
	n int
}

fn find(n int) ?C.unknown_item {
	return C.unknown_item{
		n: n
	}
}

fn main() {
	item := find(2) or { return }
	println(item.n)
}
