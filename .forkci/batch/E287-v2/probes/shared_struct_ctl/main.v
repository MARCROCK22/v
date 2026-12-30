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
	s shared tags.Label
}

fn main() {
	shared s := tags.Label{
		n: 3
	}
	h := Holder{}
	rlock s {
		println(s.n)
	}
	rlock h.s {
		println(h.s.n)
	}
	println(Named(Tag{1}).name())
}
