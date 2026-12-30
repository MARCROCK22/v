module calc

const print = add

fn add(n int) int {
	return n + 1000
}

pub fn get() int {
	return print(1)
}
