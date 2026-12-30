struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := []Item{len: 2}
	println(items[1].size)
}
