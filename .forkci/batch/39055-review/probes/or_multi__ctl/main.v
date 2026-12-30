fn same(value string) string {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn pair(ok bool) !(Item, int) {
	if !ok {
		return error('no pair')
	}
	return Item{
		text: 'a'
		size: 1
	}, 7
}
fn main() {
	item, n := pair(true) or { panic(err) }
	println('${item.text} ${n}')
}
