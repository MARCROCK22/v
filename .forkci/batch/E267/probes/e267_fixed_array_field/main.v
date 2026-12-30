fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

struct Outer {
	items [2]Item
}

fn main() {
	outers := map[string]Outer{}
	println(outers['a'].items[1].text)
}
