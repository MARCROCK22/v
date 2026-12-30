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
	println(box_here())
	println(Named(Tag{1}).name())
}

fn label(n Named) string {
	return n.name()
}
