struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
struct Outer {
	item Item
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := map[string]Outer{}
	println(items['a'].item.size)
}
