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

fn text_of(tag Named) string {
	return tag.name()
}

fn (a Item) == (b Item) bool {
	return text_of(a.tag) == text_of(b.tag)
}

fn main() {
	items := [Item{Tag{1}}, Item{Tag{2}}]
	println(Item{Tag{2}} in items)
	println(Item{Tag{3}} in items)
}
