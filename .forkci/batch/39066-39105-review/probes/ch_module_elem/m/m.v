module m

pub struct Item {
pub:
	a i64
	b i64
	c i64
}

pub const queue = chan Item{cap: 2}
