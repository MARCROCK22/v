struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
const first = Item{}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	println(first.size)
}
