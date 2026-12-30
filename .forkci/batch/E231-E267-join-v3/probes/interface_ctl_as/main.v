fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

interface Value {}

fn read(v Value) string {
	items := v as map[string]Item
	return items['a'].text
}

fn main() {
	println(read(map[string]Item{}))
}
