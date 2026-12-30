fn same[T](value T) T {
	return value
}

interface Named {
	name() string
}

struct Plain {
	n int
}

fn (p Plain) name() string {
	return 'plain ${p.n}'
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return same('tag ${t.n}')
}

struct Item {
	tag Named
}

fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}

fn main() {
	items := [Item{Plain{1}}, Item{Tag{1}}]
	println(Item{Tag{1}} in items)
	println(Item{Plain{2}} in items)
}
