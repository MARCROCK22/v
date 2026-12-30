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
	tags map[string]Named
}

fn (a Item) == (b Item) bool {
	left := a.tags['k'] or { return false }
	right := b.tags['k'] or { return false }
	return left.name() == right.name()
}

fn tagged(n int) Item {
	return Item{
		tags: {
			'k': Named(Tag{n})
		}
	}
}

fn main() {
	println(same(7))
	items := [tagged(1)]
	println(tagged(1) in items)
	println(tagged(2) in items)
}
