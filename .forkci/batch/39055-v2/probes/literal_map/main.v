struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
fn main() {
	items := map[string]Item{}
	println(items['a'].size)
}
