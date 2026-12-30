module zone

pub struct Shared {
pub mut:
	n int
}

pub fn value() Shared {
	return Shared{8}
}
