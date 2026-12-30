fn same[T](value T) T {
	return value
}

interface Named {
	name() string
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return 'tag'
}

fn (t Tag) str() string {
	return same('str ${t.n}')
}

struct Item {
	tag Named
}

fn (a Item) == (b Item) bool {
	return '${a.tag}' == '${b.tag}'
}

fn main() {
	println(same(7))
	items := [Item{Tag{1}}, Item{Tag{2}}]
	println(Item{Tag{2}} in items)
	println(Item{Tag{3}} in items)
}
