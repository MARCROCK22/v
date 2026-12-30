fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	flag := arguments().len > 0
	a, n, b := if flag {
		Item{
			text: 'a'
		}, 1, Item{
			text: 'b'
		}
	} else {
		Item{
			text: 'c'
		}, 2, Item{
			text: 'd'
		}
	}
	println('${a.text} ${n} ${b.text}')
}
