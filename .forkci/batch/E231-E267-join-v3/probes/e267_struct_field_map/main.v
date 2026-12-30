fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

struct Box {
	items map[string]Item
}

fn (b Box) read() string {
	return b.items['a'].text
}

fn main() {
	println(Box{}.read())
}
