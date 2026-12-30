module zone

pub struct Shared {
pub mut:
	name string
}

pub fn make() Shared {
	return Shared{"far"}
}
