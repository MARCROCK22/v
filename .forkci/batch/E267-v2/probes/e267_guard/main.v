fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	groups := {
		'x': map[string]Item{}
	}
	if items := groups['x'] {
		println(items['a'].text)
	}
}
