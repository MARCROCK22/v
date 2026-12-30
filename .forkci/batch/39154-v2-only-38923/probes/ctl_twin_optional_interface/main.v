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
	tag ?Named
}

fn (a Item) == (b Item) bool {
	left := a.tag or { return false }
	right := b.tag or { return false }
	return left.name() == right.name()
}

fn main() {
	println(same(7))
	items := [Item{Named(Tag{1})}]
	println(Item{Named(Tag{1})} in items)
	println(Item{Named(Tag{2})} in items)
}
