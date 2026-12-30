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
	things := map[string]Thing{}
	println(show(things['a']))
}
