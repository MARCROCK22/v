module other

pub struct Box[T] {
pub:
	k int = 9
	v T
}

pub fn read() int {
	return Box[int]{ v: 2 }.k
}
