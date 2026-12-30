module config

pub struct Limits {
pub mut:
	size  int
	sides []int
}

pub const limits = Limits{
	sides: [1, 2]
}
pub const spare = Limits{}
pub const sides = [1, 2]
pub const names = {
	'a': 1
}
pub const size = int(1)
pub const text = 'abc'
pub const ratio = 1.5
