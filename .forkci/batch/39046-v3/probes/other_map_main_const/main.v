const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

fn main() {
	println([1, 2].map(inc))
}
