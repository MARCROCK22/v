fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

fn main() {
	flag := arguments().len > 0
	item, n := match flag {
		true {
		Item{
			text: 'a'
		}, 1
		}
		else {
		Item{
			text: 'b'
		}, 2
		}
	}
	println('${item.text} ${n}')
}
