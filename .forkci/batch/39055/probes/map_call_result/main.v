fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn all() map[string]Item {
	return map[string]Item{}
}

fn main() {
	println(all()['a'].text)
}
