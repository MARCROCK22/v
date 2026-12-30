fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	shared items := map[string]Item{}
	text := rlock items {
		items['a'].text
	}
	println(text)
}
