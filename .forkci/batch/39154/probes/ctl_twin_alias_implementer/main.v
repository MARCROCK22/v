fn same[T](value T) T {
	return value
}

interface Named {
	name() string
}

type Id = int

fn (i Id) name() string {
	return same('id ${int(i)}')
}

struct Item {
	tag Named
}

fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}

fn main() {
	println(same(7))
	items := [Item{Id(1)}]
	println(Item{Id(1)} in items)
	println(Item{Id(2)} in items)
}
