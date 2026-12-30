module tags

pub interface Named {
	name() string
}

pub struct Item {
pub:
	tag Named
}

pub fn (a Item) == (b Item) bool {
	return a.tag.name() == b.tag.name()
}
