module config

pub struct Limits {
pub:
	low int
}

pub const limits = Limits{}

pub fn walk[T](x T) {
	$for item in Limits.fields {
		println(item.name)
	}
	println(x)
}
