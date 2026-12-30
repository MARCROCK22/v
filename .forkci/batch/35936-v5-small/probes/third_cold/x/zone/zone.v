module zone

pub const limit = 9

pub struct Shared {
pub mut:
	name string
	n    int
}

pub fn shared_value() Shared {
	return Shared{'third', 3}
}
