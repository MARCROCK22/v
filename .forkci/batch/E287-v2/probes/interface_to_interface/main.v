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

interface Any {
	name() string
}

fn main() {
	for a in [Any(tags.Named{ n: 3 }), Any(Tag{1})] {
		if a is Named {
			println('${a.name()} ${a is tags.Named}')
		}
		n := a as Named
		println(n.name())
	}
}
