struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
fn first[T](items map[string]T) T {
	return items['a']
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	println(first(map[string]Item{}).size)
}
