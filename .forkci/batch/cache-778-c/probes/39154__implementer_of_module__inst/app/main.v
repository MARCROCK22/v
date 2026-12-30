module main

import tags

interface Named {
	name() string
}

struct Item {
	tag Named
}

fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}

fn main() {
	items := [Item{tags.Tag{1}}]
	println(Item{tags.Tag{1}} in items)
	println(Item{tags.Tag{2}} in items)
}
