fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	items := [Item{
		text: 'a'
	}]
	println(items[0].text)
}
