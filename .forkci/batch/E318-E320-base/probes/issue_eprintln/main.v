const eprintln = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	x := eprintln(1)
	assert x == 1001
}
