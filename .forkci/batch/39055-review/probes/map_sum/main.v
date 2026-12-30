fn same[T](value T) T {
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
	things := map[string]Thing{}
	println(show(things['a']))
}
