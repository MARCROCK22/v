module deeper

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
