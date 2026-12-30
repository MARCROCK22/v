fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	mut items := [Item{
		text: 'given'
		size: 1
	}]
	mut item := items[0] or { return }
	item.text = 'changed'
	println('${items[0].text} ${item.text}')
}
