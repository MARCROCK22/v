fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	items := chan Item{cap: 1}
	items <- Item{
		text: 'sent'
	}
	select {
		item := <-items {
			println(item.text)
		}
	}
}
