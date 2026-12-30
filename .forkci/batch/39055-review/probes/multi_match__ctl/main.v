fn same(value string) string {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	count := arguments().len
	item, n := match count {
		0 {
			Item{
		text: 'a'
		size: 1
	}, 1
		}
		else {
			Item{
		text: 'b'
		size: 2
	}, 2
		}
	}
	println('${item.text} ${item.size} ${n}')
}
