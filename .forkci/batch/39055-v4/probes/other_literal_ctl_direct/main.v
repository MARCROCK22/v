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
	item := Item{}
	println(item.size)
}
