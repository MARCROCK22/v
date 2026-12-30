module main

import tags

struct Named {
	n int
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return 'tag ${t.n}'
}

fn main() {
	println('${tags.show(Tag{1})} ${Named{7}.n}')
}
