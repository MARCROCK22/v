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
	items := chan Item{cap: 1}
	items <- Item{
		size: 7
	}
	if item := <-items {
		println(item.size)
	}
}
