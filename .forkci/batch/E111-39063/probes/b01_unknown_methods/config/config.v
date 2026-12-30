@[has_globals]
module config

pub struct Limits {
pub:
	low int
}

pub enum Mode {
	fast
	slow
}

pub __global active = Limits{}

@[inline]
pub fn describe(name string) string {
	return name
}

pub fn walk() {
	limits := Limits{}
	$for field in limits.fields {
		println(field.name)
	}
	$for field in Limits.fields {
		println(field.name)
	}
	$for param in describe.params {
		println(param.name)
	}
	$for field in active.fields {
		println(field.name)
	}
}
