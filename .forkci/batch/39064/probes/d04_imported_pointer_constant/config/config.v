@[has_globals]
module config

pub struct Item {
pub mut:
	n int
}

pub struct Limits {
pub mut:
	inner Item
	ref   &Item = unsafe { nil }
	sides []int
}

pub const limits = Limits{
	ref:   &Item{}
	sides: [1, 2]
}
pub const items = [Item{}]
pub const state = &Limits{
	sides: [1, 2]
}

pub __global active = Limits{
	sides: [1, 2]
}

pub fn grow(mut i Item) {
	i.n++
}
