module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub type Make = fn (Box[int]) (Box[u8], int)
