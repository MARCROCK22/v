@[has_globals]
module config

pub struct Limits {
pub mut:
	size  int
	sides []int
}

pub struct Base {
pub mut:
	limits Limits
}

pub struct Outer {
	Base
pub mut:
	n     int
	sides []int
}

pub struct Box[T] {
pub mut:
	value T
	sides []int
}

pub const limits = Limits{
	size:  1
	sides: [1, 2]
}
pub const outer = Outer{
	n:     1
	sides: [1, 2]
}
pub const box = Box[int]{
	value: 1
	sides: [1, 2]
}
pub const sides = [1, 2]
pub const names = {
	'a': 1
}
pub const size = int(1)
pub const literal = 1
pub const text = 'abc'
pub const state = &Limits{
	size: 1
}

pub __global active = Limits{
	size:  1
	sides: [1, 2]
}
pub __global counter = 1
