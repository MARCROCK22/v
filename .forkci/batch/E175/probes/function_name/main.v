fn doubled(n int) int {
	return n * 2
}

__global x = [1, 2].map(doubled)

fn main() {
	println(x)
}
