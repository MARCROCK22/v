module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

$if linux {
	pub interface Source {
		get() Box[int]
	}

	pub fn unused(s Source) int {
		return s.get().value
	}
}
