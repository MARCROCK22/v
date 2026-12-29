module re

fn helper(n int) int {
	return n + 1000
}

const limit = 5
const twice = [1, 2, 3]
const inc = helper
const label = 'private label'
const triple = fn (n int) int {
	return n * 300
}

pub fn len() int {
	return limit + twice.len + inc(1) + triple(1) + label.len
}
