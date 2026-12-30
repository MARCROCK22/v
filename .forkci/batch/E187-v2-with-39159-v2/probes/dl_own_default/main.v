struct Box[T] {
	value T
	pad   int = 3
}
struct Item {
	size int = Box{value: 4}.pad
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].size)
}
