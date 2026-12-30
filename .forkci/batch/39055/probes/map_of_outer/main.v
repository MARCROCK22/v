fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
struct Outer {
	item Item
}

fn main() {
	items := map[string]Outer{}
	println(items['a'].item.text)
}
