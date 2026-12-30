fn source() []int {
	calls++
	return [1, 2]
}

__global calls int
__global x = source().map(it * 2)

fn main() {
	println(x)
	println(calls)
}
