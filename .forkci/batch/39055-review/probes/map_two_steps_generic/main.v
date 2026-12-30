fn same[T](value T) T {
	return value
}
fn outer[T](value T) T {
	return same(value)
}
struct Item {
	text string = outer('item')
}
fn main() {
	items := map[string]Item{}
	println(items['a'].text)
}
