@[has_globals]
module config

pub struct Limits {
pub mut:
	size  int
	sides []int
}

pub fn (mut l Limits) grow() {
	l.size++
}

pub __global limits = Limits{}
pub __global table = [5]
pub __global counter = 1

pub fn bump() {
	config.counter++
	config.limits.size++
	config.table << 9
}
