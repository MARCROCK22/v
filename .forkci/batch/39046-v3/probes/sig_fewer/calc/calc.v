module calc

const inc = add_two

fn add_two(a int, b int) int {
	return a * 10 + b
}

pub fn get() int {
	return inc(1, 2)
}
