module m

const size = 3

pub struct Box {
pub:
	k int
	v int = size
}

pub fn show() string {
	size := 500
	b := Box{}
	return "${b.v} ${size}"
}
