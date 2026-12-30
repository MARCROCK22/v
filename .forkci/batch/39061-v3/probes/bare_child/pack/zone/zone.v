module zone

pub struct Shared {
pub mut:
	label string
}

pub fn make() Shared {
	return Shared{"child"}
}
