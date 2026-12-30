struct Box {
	n int
}

fn (b Box) map(k int) int {
	return b.n * k
}

fn (b Box) count(k int) int {
	return b.n + k
}

__global x = Box{ n: 2 }.map(3)
__global y = Box{ n: 2 }.count(3)

fn main() {
	println(x)
	println(y)
}
