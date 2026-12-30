interface Named {
	name() string
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return show(t.n)
}

struct Item {
	tag Named
}

fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}

fn show[T](value T) string {
	return 'show ${value}'
}

fn main() {
	println(show('x'))
	items := [Item{Tag{1}}]
	println(Item{Tag{1}} in items)
	println(Item{Tag{2}} in items)
}
