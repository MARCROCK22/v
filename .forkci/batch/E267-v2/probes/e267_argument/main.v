fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn show(item Item) string {
	return item.text
}

fn main() {
	items := map[string]Item{}
	println(show(items['a']))
}
