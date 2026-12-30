fn same(value string) string {
	return value
}

@[heap]
struct Item {
mut:
	text string = same('item')
}

fn change(mut item Item) {
	item.text += '!'
}

fn main() {
	flag := arguments().len > 0
	mut item, n := if flag {
		Item{
			text: 'a'
		}, 1
	} else {
		Item{
			text: 'b'
		}, 2
	}
	change(mut item)
	before := item
	change(mut item)
	println('${item.text} ${before.text} ${n}')
}
