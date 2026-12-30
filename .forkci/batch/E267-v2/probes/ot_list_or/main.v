fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	items := [Item{
		text: 'given'
		size: 1
	}]
	item := items[0] or { return }
	println(item.text)
}
