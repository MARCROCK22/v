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
	mut list := []Named{}
	list << Tag{1}
	list << Named(Tag{2})
	println('${list[0].name()} ${list[1].name()} ${tags.count()}')
}
