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
	i := Item{Tag{1}}
	println('${i.tag.name()} ${tags.count()}')
}
