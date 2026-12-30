fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

items := map[string]Item{}
if items.len == 0 {
	println(items['a'].text)
}
