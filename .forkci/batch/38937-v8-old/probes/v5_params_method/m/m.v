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

pub struct Maker {
	k int = 2
}

pub fn (m Maker) make(w Wants) int {
	return m.k * 1000 + wants(w)
}

pub struct Box {
pub:
	k int
	v int = Maker{}.make()
}
