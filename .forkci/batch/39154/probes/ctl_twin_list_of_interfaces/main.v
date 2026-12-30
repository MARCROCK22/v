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
	tags []Named
}

fn (a Item) == (b Item) bool {
	for i, tag in a.tags {
		if tag.name() != b.tags[i].name() {
			return false
		}
	}
	return true
}

fn main() {
	println(same(7))
	items := [Item{[Named(Tag{1})]}]
	println(Item{[Named(Tag{1})]} in items)
	println(Item{[Named(Tag{2})]} in items)
}
