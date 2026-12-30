module tags

pub interface Named {
	name() string
}

pub struct Tag {
pub:
	n int
}

pub fn (t Tag) name() string {
	return 'module ${t.n}'
}

pub struct Item {
pub:
	tag Named
}

pub fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}
