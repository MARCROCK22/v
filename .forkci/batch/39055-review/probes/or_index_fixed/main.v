fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	lists := [][2]Item{}
	pair := lists[0] or { [Item{
		text: 'a'
		size: 1
	}, Item{
		text: 'b'
		size: 2
	}]! }
	println(pair[0].text)
}
