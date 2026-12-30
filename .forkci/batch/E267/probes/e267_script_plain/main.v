fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

items := map[string]Item{}
println(items['a'].text)
