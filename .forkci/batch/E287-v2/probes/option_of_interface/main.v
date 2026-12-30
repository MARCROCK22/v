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

fn find(n int) ?Named {
	if n < 0 {
		return none
	}
	return Tag{n}
}

fn main() {
	v := find(3) or { Tag{0} }
	w := find(-1) or { Tag{0} }
	println('${v.name()} ${w.name()} ${tags.count()}')
}
