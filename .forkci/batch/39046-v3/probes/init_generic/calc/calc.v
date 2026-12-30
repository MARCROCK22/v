module calc

fn pick[T](n T) T {
	return n + 1000
}

const inc = pick[int]

pub fn get() int {
	return inc(1)
}
