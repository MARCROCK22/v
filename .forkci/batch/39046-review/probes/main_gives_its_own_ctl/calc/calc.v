module calc

const plus = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn both(f fn (int) int, n int) string {
	return '${f(n)} ${plus(n)} ${[n].map(f)} ${[n].map(plus)}'
}

pub fn get() string {
	return both(plus, 1)
}
