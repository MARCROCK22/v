fn maybe(n int) ?[2]int {
	if n == 0 {
		return none
	}
	return [n, 2]!
}

__global x = if a := maybe(1) { a } else { [0, 0]! }
__global y = if a := maybe(0) { a } else { [0, 0]! }

fn main() {
	println(x)
	println(y)
}
