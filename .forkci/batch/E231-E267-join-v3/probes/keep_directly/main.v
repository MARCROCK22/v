fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	items := [Item{
		text: 'given'
		size: 1
	}]
	println((items[0] or { Item{
			text: 'other'
			size: 2
		} }).text)
	println((items[1] or { Item{
			text: 'other'
			size: 2
		} }).text)
}
