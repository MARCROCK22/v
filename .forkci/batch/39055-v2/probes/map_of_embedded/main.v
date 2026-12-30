fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
struct Outer {
	Item
}

fn main() {
	items := map[string]Outer{}
	println(items['a'].text)
}
