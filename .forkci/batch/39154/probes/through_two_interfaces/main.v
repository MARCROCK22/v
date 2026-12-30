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

interface Holder {
	text() string
}

struct Hand {
	tag Named
}

fn (h Hand) text() string {
	return h.tag.name()
}

struct Item {
	holder Holder
}

fn (a Item) == (b Item) bool {
	return a.holder.text() == b.holder.text()
}

fn main() {
	items := [Item{Hand{Tag{1}}}]
	println(Item{Hand{Tag{1}}} in items)
	println(Item{Hand{Tag{2}}} in items)
}
