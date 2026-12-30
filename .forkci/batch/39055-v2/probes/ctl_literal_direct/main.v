struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
fn main() {
	item := Item{}
	println(item.size)
}
