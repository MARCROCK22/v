struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
struct Outer {
	items [2]Item
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := map[string]Outer{}
	println(items['a'].items[1].size)
}
