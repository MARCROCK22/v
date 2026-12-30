module other

import store as cache

fn triple(n int) int {
	return n * 3
}

fn limit(n int) int {
	return n
}

pub fn run() string {
	f := triple
	fs := [limit, triple]
	return '${triple(4)} ${f(5)} ${fs[0](1)} ${fs[1](1)} ${cache.str()} ${cache.len()} ${cache.contains('a')}'
}
