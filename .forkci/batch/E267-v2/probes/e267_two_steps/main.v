fn deep(value string) string {
	return value
}

fn same(value string) string {
	return deep(value)
}

struct Item {
	text string = same('item')
}

fn main() {
	items := map[string]Item{}
	println(items['a'].text)
}
