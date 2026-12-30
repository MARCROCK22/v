fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	flag := arguments().len > 0
	item, n := if flag {
		?Item(Item{
			text: 'a'
		}), 1
	} else {
		?Item(none), 2
	}
	println('${item?.text} ${n}')
}
