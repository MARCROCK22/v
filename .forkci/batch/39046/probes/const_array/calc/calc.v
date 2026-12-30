module calc

const inc = sum

fn sum(n []int) []int {
	mut total := 0
	for v in n {
		total += v
	}
	return [total, n.len]
}

pub fn get() []int {
	return inc([1, 2, 3])
}
