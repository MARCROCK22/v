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

fn (n Named) shout() string {
	return n.name() + '!'
}

fn (a Item) == (b Item) bool {
	return a.tag.shout() == b.tag.shout()
}

fn main() {
	println(same(7))
	items := [Item{Tag{1}}, Item{Tag{2}}]
	println(Item{Tag{2}} in items)
	println(Item{Tag{3}} in items)
}
