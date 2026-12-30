struct Box[T] {
	value T
}
struct Item {
	size int = Box{value: 4}.value
}
items := chan Item{cap: 1}
items <- Item{
	size: 7
}
if item := <-items {
	println(item.size)
}
