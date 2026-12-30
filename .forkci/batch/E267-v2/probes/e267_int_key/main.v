fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	items := map[int]Item{}
	println(items[4].text)
}
