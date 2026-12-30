struct Box[T] {
	value T
}
struct Outer[T] {
	value T
	size  int = Box{value: 4}.value
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := map[string]Outer[string]{}
	println(items['a'].size)
}
