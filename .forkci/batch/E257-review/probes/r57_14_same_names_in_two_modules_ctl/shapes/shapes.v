module shapes

pub struct Place {
pub:
	x int
}

pub struct Extent {
pub mut:
	w int
}

pub struct Crate[T] {
pub:
	value T
}

// The type of the caller has a field that is `mut`, and the one of this module has not.
pub fn change[T](mut target T) {
	target.x = 7
}

// Here it is the other way round.
pub fn own[T](value T) int {
	mut p := Extent{}
	p.w = 3
	return p.w
}
