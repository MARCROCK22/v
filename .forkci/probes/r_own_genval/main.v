module main

import re

fn limit(n int) int {
	return n
}

fn g[T](x T) string {
	fs := [limit]
	return '${x} ${fs[0](1)}'
}

fn main() {
	println(re.len())
	fs := [limit]
	println(fs[0](1))
	println(g(1))
}
