fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

fn create() (Item, int) {
	return Item{
		text: 'made'
	}, 7
}

fn main() {
	flag := arguments().len > 0
	item, n := if flag {
		create()
	} else {
		Item{
			text: 'b'
		}, 2
	}
	println('${item.text} ${n}')
}
