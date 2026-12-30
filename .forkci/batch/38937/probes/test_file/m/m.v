module m

pub struct Box {
pub:
	v [2]int = [2]int{init: 3}
	w []int = [1].map(it + 1)
}
