fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	items := map[string]map[int]Item{}
	println(items['a'][1].text)
}
