module main

import tags

fn same[T](value T) T {
	return value
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return same('tag ${t.n}')
}

fn main() {
	items := [tags.Item{Tag{1}}]
	println(tags.Item{Tag{1}} in items)
	println(tags.Item{Tag{2}} in items)
}
