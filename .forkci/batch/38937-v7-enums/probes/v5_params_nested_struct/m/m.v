module m

pub const size = 3

pub struct Inner {
pub:
	list []int = [1].map(it + size)
}

@[params]
pub struct Wants {
pub:
	inner Inner
}

pub fn wants(w Wants) int {
	return w.inner.list[0]
}

pub struct Box {
pub:
	k int
	v int = wants()
}
