fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

struct Outer {
	item Item
	size int = 3
}

fn main() {
	flag := arguments().len > 0
	item, n := if flag {
		Outer{
			item: Item{
				text: 'a'
			}
		}, 1
	} else {
		Outer{
			item: Item{
				text: 'b'
			}
		}, 2
	}
	println('${item.item.text} ${item.size} ${n}')
}
