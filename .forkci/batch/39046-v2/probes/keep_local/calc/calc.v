module calc

const inc = 5

fn use(inc fn (int) int) int {
	return inc(1)
}

pub fn get() int {
	plus := fn (n int) int {
		return n + 1000
	}
	return use(plus) + inc
}
