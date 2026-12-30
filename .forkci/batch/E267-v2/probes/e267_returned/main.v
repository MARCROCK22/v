fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn find(items map[string]Item) Item {
	return items['a']
}

fn main() {
	println(find(map[string]Item{}).text)
}
