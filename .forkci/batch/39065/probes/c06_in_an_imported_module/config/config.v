module config

pub struct Limits {
pub mut:
	size  int
	sides []int
}

pub const limits = Limits{
	sides: [1, 2]
}

pub fn change[T](x T) T {
	limits.size = 3
	return x
}
