fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Inner = int | map[string]Item
type Outer = Inner | string

fn read(outer Outer) string {
	if outer is Inner {
		if outer is map[string]Item {
			return outer['a'].text
		}
	}
	return 'other'
}

fn main() {
	println(read(Outer(Inner(map[string]Item{}))))
}
