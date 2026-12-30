module other

pub const limit = 5

pub enum Level {
	low  = 2
	high = 4
}

pub struct Shared {
pub mut:
	n int = 50
}

pub fn Shared.make() Shared {
	return Shared{51}
}

pub fn number() int {
	return 2
}

pub fn total() int {
	return 52
}

fn hidden() int {
	return 9
}
