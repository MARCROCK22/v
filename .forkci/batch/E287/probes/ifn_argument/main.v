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

fn show(n Named) string {
	return n.name()
}

fn main() {
	println('${show(Tag{1})} ${tags.count()}')
}
