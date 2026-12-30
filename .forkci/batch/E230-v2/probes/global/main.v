@[has_globals]
module main

struct Limits {
	size int
}

__global total = Limits{
	size: 1
}

fn main() {
	println(total.size)
	println([1, 2].map(fn (total int) int {
		return total + 1
	}))
	println(total.size)
}
