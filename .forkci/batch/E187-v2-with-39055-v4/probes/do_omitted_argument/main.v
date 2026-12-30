struct Box[T] {
	value T
}
@[params]
struct Item {
	size int = Box{value: 4}.value
}
fn show(item Item) {
	println(item.size)
}
fn main() {
	show()
}
