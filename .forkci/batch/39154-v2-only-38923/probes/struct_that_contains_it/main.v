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
	return a.tag.name() == b.tag.name()
}

struct Box {
	item Item
}

fn main() {
	println(Box{Item{Tag{1}}} == Box{Item{Tag{1}}})
	println(Box{Item{Tag{1}}} == Box{Item{Tag{2}}})
}
