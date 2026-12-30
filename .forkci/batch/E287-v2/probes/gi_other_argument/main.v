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

struct Item {
	tag Reader[int]
}

fn (a Item) == (b Item) bool {
	return a.tag.get() == b.tag.get()
}

fn main() {
	items := [Item{Tag{1}}]
	println(Item{Tag{1}} in items)
	println(tags.Reader[string]{ n: 'x' }.n)
}
