module m

__global limit = [1, 2, 3]!

pub fn get() [3]int {
	return limit
}
