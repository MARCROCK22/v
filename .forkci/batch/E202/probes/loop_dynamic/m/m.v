module m

__global sizes [3]int
__global limit = 7

fn init() {
	sizes = [1, 2, 3]!
}

pub fn get() int {
	return limit
}
