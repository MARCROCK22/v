fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Thing = Item | int

fn main() {
	things := [Thing(5)]
	thing := things[4] or { Thing(6) }
	if thing is int {
		println(thing)
	}
}
