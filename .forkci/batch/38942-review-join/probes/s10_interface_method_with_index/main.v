struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

interface Named {
	text() string
}

struct Tag {
	items Items
}

fn (t Tag) text() string {
	return 't${t.items[0]}'
}

struct V {
	x Named
}

fn (a V) == (b V) bool {
	return a.x.text() == b.x.text()
}

fn main() {
	println(V{Tag{Items{[1]}}} in [V{Tag{Items{[1]}}}])
	println(V{Tag{Items{[1]}}} in [V{Tag{Items{[2]}}}])
}
