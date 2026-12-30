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

fn same[T](x T) T {
	return x
}

fn main() {
	println(same(tags.Named{}).n)
	println(same(tags.Outer{}).n)
}
