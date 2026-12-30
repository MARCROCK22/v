fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	items := map[string]Item{}
	if item := items['a'] {
		println(item.text)
	} else {
		println('none')
	}
}
