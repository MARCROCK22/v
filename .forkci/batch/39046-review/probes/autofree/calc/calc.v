module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() int {
	f := inc
	return inc(1) + f(2)
}
