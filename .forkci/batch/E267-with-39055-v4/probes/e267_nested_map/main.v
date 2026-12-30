fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	items := map[string]map[string]Item{}
	println(items['a']['b'].text)
}
