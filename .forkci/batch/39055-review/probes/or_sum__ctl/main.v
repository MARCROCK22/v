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
fn thing(ok bool) !Thing {
	if !ok {
		return error('no thing')
	}
	return Thing(4)
}
fn main() {
	x := thing(true) or { Thing(5) }
	println(show(x))
}
