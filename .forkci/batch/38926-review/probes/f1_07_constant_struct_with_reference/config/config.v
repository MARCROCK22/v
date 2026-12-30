module config

pub struct Inner {
pub mut:
	n int
}

pub struct Linked {
pub mut:
	size int
	link &Inner = unsafe { nil }
}

pub struct Limits {
pub mut:
	size  int
	sides []int
	names map[string]int
	inner Inner
	fixed [3]int
}

@[flag]
pub enum Flags {
	a
	b
}

pub const v = Linked{
	size: 1
	link: &Inner{}
}
