module shapes

pub struct Point {
pub:
	x int
}

pub struct Size {
pub mut:
	w int
}

pub struct Box[T] {
pub:
	value T
}

// The type of the caller has a field that is `mut`, and the one of this module has not.
pub fn change[T](mut target T) {
	target.x = 7
}

// Here it is the other way round.
pub fn own[T](value T) int {
	mut p := Size{}
	p.w = 3
	return p.w
}
