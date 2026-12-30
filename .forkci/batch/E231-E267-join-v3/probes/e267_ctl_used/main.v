fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	println(same('used'))
	items := map[string]Item{}
	println(items['a'].text)
}
