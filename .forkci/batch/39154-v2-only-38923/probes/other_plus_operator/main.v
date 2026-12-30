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

fn (a Item) + (b Item) Item {
	println(a.tag.name() + b.tag.name())
	return a
}

fn main() {
	mut item := Item{Tag{1}}
	item += Item{Tag{2}}
	println('end')
}
