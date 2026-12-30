@[has_globals]
module main

struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
__global first Item
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	println(first.size)
}
