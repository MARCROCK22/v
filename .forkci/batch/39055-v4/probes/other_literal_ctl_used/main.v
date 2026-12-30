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
	items := map[string]Item{}
	println(items['a'].size)
	println(Box{value: 5}.value)
}
