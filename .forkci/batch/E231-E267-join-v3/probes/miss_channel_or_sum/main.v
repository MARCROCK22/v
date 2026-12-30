fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Thing = Item | int

fn main() {
	ch := chan Thing{cap: 1}
	ch <- Thing(5)
	thing := <-ch or { Thing(6) }
	if thing is int {
		println(thing)
	}
}
