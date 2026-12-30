module calc

pub fn total(a ...int) int {
	return sum_of(...a)
}

fn sum_of(a ...int) int {
	mut n := 0
	for v in a {
		n += v
	}
	return n
}
