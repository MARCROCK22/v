struct Box[T] {
	value T
}
struct Item {
	read fn () int = fn () int {
		return Box{value: 4}.value
	}
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].read())
}
