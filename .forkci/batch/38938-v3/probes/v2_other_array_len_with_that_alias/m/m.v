module m

const base = 10

pub const size = 4
pub const total = base + size

pub enum Own {
	a = total
	b
}

pub fn len() int {
	a := [total]int{}
	return a.len
}
