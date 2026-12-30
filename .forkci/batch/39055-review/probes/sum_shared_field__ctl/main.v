fn same(value string) string {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
struct First {
	item Item
}
struct Second {
	item Item
}
type Either = First | Second
fn main() {
	e := Either(First{
		item: Item{
		text: 'given'
		size: 1
	}
	})
	println(e.item.text)
}
