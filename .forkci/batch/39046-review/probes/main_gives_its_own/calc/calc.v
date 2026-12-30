module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn both(f fn (int) int, n int) string {
	return '${f(n)} ${inc(n)} ${[n].map(f)} ${[n].map(inc)}'
}

pub fn get() string {
	return both(inc, 1)
}
