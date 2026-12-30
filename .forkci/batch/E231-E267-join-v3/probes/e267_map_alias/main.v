fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Items = map[string]Item

fn main() {
	items := Items(map[string]Item{})
	println(items['a'].text)
}
