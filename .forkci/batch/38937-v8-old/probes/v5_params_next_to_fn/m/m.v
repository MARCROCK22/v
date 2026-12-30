module m

pub const size = 3

@[params]
pub struct Wants {
pub:
	n int
	list []int = [1].map(it + size)
}

pub fn wants(w Wants) int {
	return w.n * 100 + w.list[0]
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = wants()
}
