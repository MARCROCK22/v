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

struct Holder {
	tags.Named
	m int = 6
}

fn main() {
	a := Holder{}
	b := Holder{
		n: 3
	}
	c := Holder{
		Named: tags.Named{
			n: 8
		}
	}
	println('${a.n} ${a.m} ${b.n} ${c.n}')
}
