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
	n := if tags.count() == 7 { Named(Tag{1}) } else { Named(Tag{2}) }
	println(n.name())
}
