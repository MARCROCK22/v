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

fn main() {
	mut list := []Reader[int]{}
	list << Tag{1}
	list << Tag{2}
	for r in list {
		println(r.get())
	}
	println(tags.Reader[int]{ n: 3 }.n)
}
