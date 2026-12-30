module calc

const add = add_thousand
const inc = add

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() int {
	return inc(1)
}
