struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 300}.value
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	println(Box{value: u8(5)}.value)
	items := map[string]Item{}
	println(items['a'].size)
}
