module calc

const plus = add_thousand
const twice = double
const list = [plus, twice]
const by_name = {
	'a': plus
}

fn add_thousand(n int) int {
	return n + 1000
}

fn double(n int) int {
	return n * 2
}

pub fn get() string {
	f := by_name['a'] or { double }
	return '${list[0](1)} ${list[1](4)} ${f(3)}'
}
