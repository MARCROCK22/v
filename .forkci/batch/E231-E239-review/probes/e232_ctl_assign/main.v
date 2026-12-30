fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

fn main() {
	flag := arguments().len > 0
	mut item := Item{
		text: 'x'
	}
	mut n := 0
	item, n = if flag {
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
