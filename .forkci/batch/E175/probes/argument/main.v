fn sum(list []int) int {
	mut n := 0
	for v in list {
		n += v
	}
	return n
}

__global x = sum([1, 2].map(it * 2))

fn main() {
	println(x)
}
