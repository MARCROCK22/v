module calc

const inc = fn (n int) int {
	return n + 1000
}

pub fn get() int {
	t := spawn inc(1)
	return t.wait()
}
