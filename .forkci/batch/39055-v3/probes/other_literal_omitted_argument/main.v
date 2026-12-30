struct Box[T] {
	value T
}
@[params]
struct Item {
	size int = Box{value: 4}.value
}
fn same[T](value T) T {
	return value
}
fn show(item Item) {
	println(item.size)
}
fn main() {
	println(same(1))
	show()
}
