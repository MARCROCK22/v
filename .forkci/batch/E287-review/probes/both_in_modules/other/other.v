module other

pub interface Named {
	name() string
}

struct Tag {
	n int
}

fn (t Tag) name() string {
	return 'tag ${t.n}'
}

struct Item {
	tag Named
}

fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}

pub fn new(n int) Named {
	return Tag{n}
}

pub fn found(n int) bool {
	return Item{Tag{n}} in [Item{Tag{1}}, Item{Named(Tag{2})}]
}

pub fn kind(n Named) string {
	return match n {
		Tag { 'tag' }
		else { 'no tag' }
	}
}
