#include "@VMODROOT/known_item.h"

struct C.known_item {
	n int
}

fn find(n int) ?C.known_item {
	return C.known_item{
		n: n
	}
}

fn main() {
	item := find(2) or { return }
	println(item.n)
}
