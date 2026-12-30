fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn value[T](items map[string]T) T {
	return items['a']
}

fn main() {
	println(value(map[string]Item{}).text)
}
