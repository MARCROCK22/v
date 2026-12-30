module lib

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

pub fn show() {
	$for f in limits.fields {
		println(f.name)
	}
	$for f in lib.limits.fields {
		println(f.name)
	}
	$for f in Limits.fields {
		println(f.name)
	}
}
