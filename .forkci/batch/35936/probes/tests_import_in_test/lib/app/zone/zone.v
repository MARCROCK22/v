module zone



pub const limit = 77

struct State {
mut:
	number ?int
	list   []int
}

pub struct Shared {
pub mut:
	total f64
	items []string
}

const state = &State{}

