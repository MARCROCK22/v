fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

const all = map[string]Item{}
const text = all['a'].text

fn main() {
	println(text)
}
