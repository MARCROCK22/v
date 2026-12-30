fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}



fn main() {
	for _ in 0 .. 2 {
		flag := arguments().len > 0
		item, n := if flag {
			Item{
				text: 'a'.repeat(3)
			}, 1
		} else {
			Item{
				text: 'b'.repeat(3)
			}, 2
		}
		println('${item.text} ${n}')
	}
}
