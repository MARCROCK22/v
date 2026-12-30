module m

const size = 3

pub struct Box {
pub:
	n int = size
}

pub struct Outer {
pub:
	box Box
}
