module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

__global start = inc(1)

pub fn get() int {
	return start
}
