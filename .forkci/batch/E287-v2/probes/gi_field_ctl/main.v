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

fn main() {
	item := Item{
		tag: Tag{1}
	}
	println(item.tag.get())
	println(tags.first([3, 4]))
}
