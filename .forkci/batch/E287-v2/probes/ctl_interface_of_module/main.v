module main

import tags
import other

struct Tag {
	n int
}

fn (t Tag) name() string {
	return 'tag ${t.n}'
}

struct Item {
	tag other.Named
}

fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}

fn main() {
	items := [Item{Tag{1}}]
	println(Item{Tag{1}} in items)
	println(tags.count())
}
