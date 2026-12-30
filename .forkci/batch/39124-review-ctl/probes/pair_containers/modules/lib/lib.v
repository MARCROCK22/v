module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}
pub fn unused() ([]Box[int], map[string]Box[u8]) {
	return [Box[int]{2}], {
		'a': Box[u8]{1}
	}
}
