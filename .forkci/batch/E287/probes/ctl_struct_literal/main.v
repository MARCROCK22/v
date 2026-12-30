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
	a := tags.Named{}
	b := &tags.Named{
		n: 2
	}
	c := [tags.Named{}, tags.Named{
		n: 3
	}]
	println('${a.n} ${b.n} ${c[0].n} ${c[1].n}')
}
