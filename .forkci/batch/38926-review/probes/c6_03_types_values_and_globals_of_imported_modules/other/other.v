module other

pub struct Inner {
pub:
	n int
}

pub struct Limits {
pub:
	inner Inner
}

pub const names = ['a']
pub const limits = Limits{}

pub enum Color {
	red
}

pub const words = 'x y'
