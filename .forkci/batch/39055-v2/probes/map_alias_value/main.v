fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
type Thing = Item

fn main() {
	items := map[string]Thing{}
	println(items['a'].text)
}
