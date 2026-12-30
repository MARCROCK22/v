fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

struct Outer {
	Item
}

fn main() {
	outers := map[string]Outer{}
	println(outers['a'].text)
}
