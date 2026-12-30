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
	a := tags.Outer{}
	b := tags.Outer{
		n: 3
	}
	c := tags.outer(6)
	println('${a.n} ${a.m} ${b.n} ${b.m} ${c.n} ${c.m}')
}
