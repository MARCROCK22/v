fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

interface Named {
	text string
}

fn main() {
	flag := arguments().len > 0
	item, n := if flag {
		Named(Item{
			text: 'a'
		}), 1
	} else {
		Named(Item{
			text: 'b'
		}), 2
	}
	println('${item.text} ${n}')
}
