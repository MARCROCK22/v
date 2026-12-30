fn half(n int) ?int {
	if n % 2 != 0 {
		return none
	}
	return n / 2
}

__global x = [1, 4].map(half(it) or { 9 })

fn main() {
	println(x)
}
