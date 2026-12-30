fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn read(items &map[string]Item) string {
	return (*items)['a'].text
}

fn main() {
	items := map[string]Item{}
	println(read(&items))
}
