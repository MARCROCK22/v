module m

pub struct Holder {
pub:
	list []int
	n    int
}

const size = 3

pub struct Box {
pub:
	k int
	v &Holder = &Holder{
		list: [1].map(it + size)
		n:    size
	}
}
