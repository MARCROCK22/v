fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn read(mut items map[string]Item) string {
	return items['a'].text
}

fn main() {
	mut items := map[string]Item{}
	println(read(mut items))
}
