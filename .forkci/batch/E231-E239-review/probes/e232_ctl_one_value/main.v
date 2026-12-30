fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

fn main() {
	flag := arguments().len > 0
	item := if flag {
		Item{
			text: 'a'
		}
	} else {
		Item{
			text: 'b'
		}
	}
	println(item.text)
}
