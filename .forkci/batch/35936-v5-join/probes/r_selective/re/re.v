module re

fn helper(n int) int {
	return n + 1000
}

const clear = 5
const twice = [1, 2, 3]
const inc = helper
const triple = fn (n int) int {
	return n * 300
}

pub fn len() int {
	return clear + twice.len + inc(1) + triple(1)
}
