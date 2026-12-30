module calc

const stop = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() int {
	if 1 + 1 == 2 {
		return stop(1)
	}
	n := stop(2)
	return n
}
