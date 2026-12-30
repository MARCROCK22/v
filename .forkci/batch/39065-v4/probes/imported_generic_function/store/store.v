module store

pub struct Limits {
pub mut:
	size int
}

pub const limits = Limits{
	size: 1
}

pub fn grow[T](limits &T) {
	unsafe {
		limits.size = 3
	}
}
