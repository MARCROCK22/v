fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	item := &Item{
		text: 'given'
	}
	list := [item]
	found := list[0] or { return }
	println(found.text)
}
