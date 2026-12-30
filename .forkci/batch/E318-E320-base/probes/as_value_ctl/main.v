const act = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	f := act
	assert f(1) == 1001
	assert [1, 2].map(act) == [1001, 1002]
}
