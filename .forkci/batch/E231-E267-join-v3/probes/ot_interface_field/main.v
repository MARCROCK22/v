fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

interface Named {
	item Item
}

struct Box {
	item Item
}

fn read(n Named) string {
	return n.item.text
}

fn main() {
	println(read(Box{
		item: Item{
			text: 'given'
			size: 1
		}
	}))
}
