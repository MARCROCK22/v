module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

fn three() Box[int] {
	return Box[int]{3}
}

pub const origin = three()
