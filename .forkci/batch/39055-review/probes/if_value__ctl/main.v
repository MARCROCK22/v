fn same(value string) string {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	flag := arguments().len > 0
	item := if flag { Item{
		text: 'a'
		size: 1
	} } else { Item{
		text: 'b'
		size: 2
	} }
	println(item.text)
}
