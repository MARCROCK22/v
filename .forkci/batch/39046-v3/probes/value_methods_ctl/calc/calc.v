module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

const is_big = over_hundred

fn over_hundred(n int) bool {
	return n > 100
}

pub fn get() string {
	a := [5, 500]
	return '${a.filter(is_big)} ${a.any(is_big)} ${a.all(is_big)} ${a.count(is_big)} ${a.map(inc)}'
}
