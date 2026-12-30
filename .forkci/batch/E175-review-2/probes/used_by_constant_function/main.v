__global x = [1, 2].map(it * 2)

fn total() int {
	return x[0] + x[1]
}

__global y = total() + [1, 2].count(it > 0)

fn main() {
	println(y)
}
