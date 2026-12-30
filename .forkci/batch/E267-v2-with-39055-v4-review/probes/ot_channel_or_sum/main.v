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
	ch := chan Thing{cap: 1}
	ch <- Thing(5)
	thing := <-ch or { return }
	println(show(thing))
}
