fn same(value string) string {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
type Thing = Item | int
fn show(thing Thing) string {
	if thing is Item {
		return thing.text
	}
	return 'other'
}
fn main() {
	things := []Thing{len: 1}
	println(show(things[0]))
}
