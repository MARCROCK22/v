const panic = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	f := panic
	assert f(1) == 1001
	assert [1, 2].map(panic) == [1001, 1002]
}
