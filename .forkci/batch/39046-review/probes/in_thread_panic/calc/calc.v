module calc

const panic = add

fn add(n int) int {
	return n + 1000
}

pub fn get() int {
	t := spawn panic(1)
	return t.wait()
}
