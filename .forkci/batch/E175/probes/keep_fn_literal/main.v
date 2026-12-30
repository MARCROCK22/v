__global x = [1, 2].map(fn (n int) int {
	return n * 2
})

fn main() {
	println(x)
}
