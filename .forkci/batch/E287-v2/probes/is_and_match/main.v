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

struct Other {}

fn (o Other) name() string {
	return 'other'
}

fn kind(n Named) string {
	return match n {
		Tag { 'tag' }
		Other { 'other' }
		else { 'none' }
	}
}

fn main() {
	println('${kind(Tag{1})} ${kind(Other{})} ${tags.count()}')
}
