module calc

pub const panic = add

fn add(n int) int {
	return n + 1000
}

pub fn get() int {
	return panic(1)
}
