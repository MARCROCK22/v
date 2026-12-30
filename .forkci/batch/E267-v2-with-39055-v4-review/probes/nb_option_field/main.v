fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

struct Holder {
	items ?map[string]Item
}

fn read(h Holder) string {
	if h.items != none {
		return h.items['a'].text
	}
	return 'none'
}

fn main() {
	println(read(Holder{ items: map[string]Item{} }))
}
