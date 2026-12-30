fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Thing = Item | int

fn show(thing Thing) string {
	return match thing {
		Item { thing.text }
		int { thing.str() }
	}
}

fn main() {
	things := [Thing(5)]
	thing := things[0] or { return }
	println(show(thing))
}
