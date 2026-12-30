fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	items := map[string]Item{}
	println(['a', 'b'].map(items[it].text))
}
