module zoo

const inc = add_five

fn add_five(n int) int {
	return n + 5
}

pub fn get() int {
	return inc(1)
}
