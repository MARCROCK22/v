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
	tag &Named
}

fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}

fn main() {
	println(same(7))
	one := Named(Tag{1})
	two := Named(Tag{2})
	items := [Item{&one}]
	println(Item{&one} in items)
	println(Item{&two} in items)
}
