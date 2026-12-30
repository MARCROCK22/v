fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	k := arguments().len
	item, n := if k > 5 {
		Item{
			text: 'a'
		}, 1
	} else if k > 0 {
		Item{
			text: 'b'
		}, 2
	} else {
		Item{
			text: 'c'
		}, 3
	}
	println('${item.text} ${n}')
}
