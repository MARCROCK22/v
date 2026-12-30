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
	println(tags.Named{})
	println([tags.Named{}] == [tags.Named{}])
}
