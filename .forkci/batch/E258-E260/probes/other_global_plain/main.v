fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

__global y = opt(0) or { 7 }

fn main() {
	println(y)
}
