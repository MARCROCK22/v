fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

fn main() {
	flag := arguments().len > 0
	println(same('used'))
	item, n := if flag {
		Item{
			text: 'a'
		}, 1
	} else {
		Item{
			text: 'b'
		}, 2
	}
	println('${item.text} ${n}')
}
