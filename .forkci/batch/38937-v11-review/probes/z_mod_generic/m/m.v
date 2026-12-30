module m

pub struct Pair[T] {
pub:
	a T
	n int = 3
}

pub struct Box {
pub mut:
	k int
	v []Pair[int] = []Pair[int]{len: 2}
}
