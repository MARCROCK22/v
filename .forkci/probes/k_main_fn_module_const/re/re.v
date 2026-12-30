module re

fn helper(n int) int {
	return n + 1000
}

const inc = helper

pub fn get() int {
	return inc(1)
}
