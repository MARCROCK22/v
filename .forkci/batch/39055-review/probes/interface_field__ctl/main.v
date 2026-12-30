fn same(value string) string {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
interface HasItem {
	item Item
}
struct First {
	item Item
}
fn main() {
	h := HasItem(First{
		item: Item{
		text: 'given'
		size: 1
	}
	})
	println(h.item.text)
}
