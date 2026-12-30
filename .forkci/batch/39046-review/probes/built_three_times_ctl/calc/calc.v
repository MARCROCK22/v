module calc

const plus = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() string {
	t := spawn plus(2)
	return '${plus(1)} ${t.wait()} ${[3].map(plus)}'
}
