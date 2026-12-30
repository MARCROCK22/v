const eprintln = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	f := eprintln
	assert f(1) == 1001
	assert [1, 2].map(eprintln) == [1001, 1002]
}
