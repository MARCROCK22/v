fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn (i Item) shown() string {
	return '<${i.text}>'
}

fn main() {
	items := map[string]Item{}
	println(items['a'].shown())
}
