module config

pub struct Limits {
pub mut:
	size  int
	sides []int
}

pub const limits = Limits{
	size:  1
	sides: [1, 2]
}

pub fn size() int {
	return limits.size
}
