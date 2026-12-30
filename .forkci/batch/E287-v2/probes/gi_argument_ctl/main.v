module main

import tags

interface Reader[T] {
	get() T
}

struct Tag {
	n int
}

fn (t Tag) get() int {
	return t.n
}

fn show(r Reader[int]) {
	println(r.get())
}

fn main() {
	show(Tag{2})
	println(tags.made(5).n)
}
