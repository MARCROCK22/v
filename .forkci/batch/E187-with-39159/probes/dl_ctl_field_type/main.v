struct Box[T] {
	value T
}
struct Item {
	box Box[int] = Box{value: 4}
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].box.value)
	println(Item{}.box.value)
}
