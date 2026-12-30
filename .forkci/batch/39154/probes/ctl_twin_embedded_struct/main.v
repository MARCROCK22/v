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

struct Outer {
	Tag
}

struct Item {
	tag Named
}

fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}

fn main() {
	println(same(7))
	items := [Item{Outer{Tag: Tag{1}}}]
	println(Item{Outer{Tag: Tag{1}}} in items)
	println(Item{Outer{Tag: Tag{2}}} in items)
}
