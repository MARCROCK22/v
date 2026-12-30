module m

fn total(list []int) int {
	mut sum := 0
	for n in list {
		sum += n
	}
	return sum
}

const size = 3

pub struct Box {
pub:
	k int
	v int = total([1, 2].map(it + size))
}
