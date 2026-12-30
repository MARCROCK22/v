fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	mut items := map[string]Item{}
	items['a'] = Item{
		text: 'given'
		size: 1
	}
	item := items['a'] or { return }
	println(item.text)
}
