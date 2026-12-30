fn same(value string) string {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn pair(ok bool) ![2]Item {
	if !ok {
		return error('no pair')
	}
	return [Item{
		text: 'a'
		size: 1
	}, Item{
		text: 'b'
		size: 2
	}]!
}
fn main() {
	items := pair(true) or { panic(err) }
	println(items[0].text)
}
