fn same[T](value T) T {
	return value
}
struct Item {
mut:
	text string = same('item')
	size int = 3
}
fn main() {
	mut items := map[string]Item{}
	items['a'].size = 7
	println(items['a'].text)
	println(items['a'].size)
}
