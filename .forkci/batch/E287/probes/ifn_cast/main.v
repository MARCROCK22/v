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

fn main() {
	n := Named(Tag{1})
	println('${n.name()} ${tags.count()}')
}
