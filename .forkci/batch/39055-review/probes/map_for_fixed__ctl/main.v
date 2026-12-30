fn same(value string) string {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
fn main() {
	items := map[string][2]Item{}
	for item in items['a'] {
		println(item.text)
	}
}
