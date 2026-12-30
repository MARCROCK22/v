fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(1))
	items := map[string]Item{}
	println(items['a'].text)
}
