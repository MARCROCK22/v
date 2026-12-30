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

pub fn more(k int, w Wants) int {
	return k * 1000 + wants(w)
}

pub struct Box {
pub:
	k int
	v int = more(size)
}
