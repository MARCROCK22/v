module calc

const halt = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() int {
	if 1 + 1 == 2 {
		return halt(1)
	}
	n := halt(2)
	return n
}
