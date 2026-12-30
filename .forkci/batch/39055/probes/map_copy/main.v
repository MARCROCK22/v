fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	items := map[string]Item{}
	item := items['a']
	println(item.text)
	println(item.size)
}
