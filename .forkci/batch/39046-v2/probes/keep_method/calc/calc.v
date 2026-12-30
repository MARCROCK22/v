module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub struct A {}

pub fn (a A) inc(n int) int {
	return n + 3
}

pub fn get() int {
	return inc(1)
}
