module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub struct Holder {
pub:
	f fn (b ...Box[int]) int = unsafe { nil }
}

pub fn unused(h Holder) int {
	return h.f()
}
