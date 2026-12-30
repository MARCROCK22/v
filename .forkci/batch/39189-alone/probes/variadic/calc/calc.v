module calc

pub const total = sum_of

fn sum_of(a ...int) int {
	mut n := 0
	for v in a {
		n += v
	}
	return n
}
