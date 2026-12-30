fn same(value string) string {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn find(ok bool) ?map[string]Item {
	if !ok {
		return none
	}
	return map[string]Item{}
}
fn main() {
	if items := find(true) {
		println(items['a'].text)
	}
}
