module calc

const plus = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() int {
	f := plus
	return plus(1) + f(2)
}
