fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	items := map[string]Item{}
	item := items['a'] or {
		Item{
			text: 'other'
			size: 1
		}
	}
	println(item.text)
}
