module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused() map[string]Box[int] {
	return {
		'a': Box[int]{3}
	}
}
