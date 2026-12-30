module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub:
	value T
}

pub fn res(n int) !(Box[u8], int) {
	if n > 9 {
		return error('big')
	}
	return Box[u8]{1}, n
}

pub fn opt(n int) ?(Box[u16], int) {
	if n > 9 {
		return none
	}
	return Box[u16]{1}, n
}
