module config

pub struct Limits {
pub mut:
	size int
}

pub fn (mut l Limits) grow() {
	l.size++
}

pub const limits = Limits{
	size: 1
}
