module m

pub struct Box {
pub:
	v []int = [1, 2].map(it + 1)
}

pub struct Outer {
pub:
	a [2]Box
	b [2]Box = [2]Box{}
	c Box = Box{}
}
