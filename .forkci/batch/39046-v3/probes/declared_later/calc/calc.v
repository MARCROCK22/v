module calc

const start = inc(2)
const again = inc
const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub fn get() string {
	return '${again(1)} ${start}'
}
