module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() string {
	f := inc
	return '${f(1)} ${inc(2)} ${[3].map(inc)}'
}
