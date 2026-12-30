@[has_globals]
module data

__global x = [1, 2].map(twice(it))

fn twice(n int) int {
	return n * 2
}

pub fn list() []int {
	return x
}
