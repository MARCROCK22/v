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
	return same('tag ${t.n}')
}

struct Item {
	tag Named
}

fn (a Item) == (b Item) bool {
	left := a.tag.name
	right := b.tag.name
	return left() == right()
}

fn main() {
	println(same(7))
	items := [Item{Tag{1}}, Item{Tag{2}}]
	println(Item{Tag{2}} in items)
	println(Item{Tag{3}} in items)
}
