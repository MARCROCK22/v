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

fn (a Item) < (b Item) bool {
	return a.tag.name() < b.tag.name()
}

fn number(item Item) int {
	return (item.tag as Tag).n
}

fn main() {
	mut items := [Item{Tag{2}}, Item{Tag{1}}]
	items.sort()
	println(number(items[0]))
	println(number(items[1]))
}
