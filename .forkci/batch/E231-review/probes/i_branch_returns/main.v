fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}



fn main() {
	k := arguments().len
	item, n := match k {
		0 {
			println('none')
			return
		}
		else {
			Item{
				text: 'a'
			}, 1
		}
	}
	println('${item.text} ${n}')
}
