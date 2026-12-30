fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	flag := arguments().len > 0
	items, n := if flag {
		[Item{
			text: 'a'
		}]!, 1
	} else {
		[Item{
			text: 'b'
		}]!, 2
	}
	println('${items[0].text} ${n}')
}
