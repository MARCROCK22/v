fn same[T](value T) T {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn read(items ?map[string]Item) string {
	if items != none {
		return items['a'].text
	}
	return 'none'
}

fn main() {
	println(read(map[string]Item{}))
}
