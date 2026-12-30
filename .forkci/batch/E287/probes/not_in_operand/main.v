module main

import tags

interface Named {
	name() string
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return 'tag ${t.n}'
}

struct Item {
	tag Named
}

fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}

fn main() {
	items := [Item{Tag{1}}, Item{Tag{2}}]
	println(Item{Tag{2}} !in items)
	println(Item{Tag{3}} !in items)
	println(tags.count())
}
