module m

__global limit = grow

fn grow(n int) int {
	return n + 10
}

pub fn get() int {
	return limit(2)
}
