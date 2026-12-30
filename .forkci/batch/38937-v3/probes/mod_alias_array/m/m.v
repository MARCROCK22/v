module m

pub type Ints = []int

pub struct Box {
pub:
	k int
	v Ints = Ints([1, 2].map(it + 1))
}
