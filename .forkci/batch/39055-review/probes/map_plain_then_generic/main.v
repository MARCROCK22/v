fn same[T](value T) T {
	return value
}
fn make_text() string {
	return same('item')
}
struct Item {
	text string = make_text()
}
fn main() {
	items := map[string]Item{}
	println(items['a'].text)
}
