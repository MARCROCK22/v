module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() string {
	t := spawn inc(2)
	return '${inc(1)} ${t.wait()} ${[3].map(inc)}'
}
