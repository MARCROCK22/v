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
	m := {
		'a': Named(Tag{1})
	}
	if v := m['a'] {
		println('${v.name()} ${tags.count()}')
	}
}
