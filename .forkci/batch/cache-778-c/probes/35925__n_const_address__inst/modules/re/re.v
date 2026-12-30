module re

const limit = 7
const rate = 2.5
const few = [4, 5, 6]
const many = [1, 2, 3]

pub struct D {
pub:
	p &int  = &limit
	m []int = many
}

pub fn address[T](x T) &int {
	return &limit
}

pub fn half[T](x T) &f64 {
	return &rate
}

fn total(xs []int) int {
	mut n := 0
	for x in xs {
		n += x
	}
	return n
}

pub fn dynamic[T](x T) int {
	return total(many) + many[0] + few[1]
}

pub fn same() bool {
	return &limit == address(1)
}
