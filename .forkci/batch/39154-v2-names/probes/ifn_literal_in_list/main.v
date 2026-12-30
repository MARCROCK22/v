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

fn main() {
	items := [Item{Tag{1}}]
	println('${items[0].tag.name()} ${tags.count()}')
}
