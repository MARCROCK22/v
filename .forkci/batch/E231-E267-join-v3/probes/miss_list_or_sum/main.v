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
	thing := things[0] or { Thing(6) }
	println(thing is int)
}
