fn yes() bool {
	return true
}



const x = if yes() { fn (n int) int { return n + 1 } } else { fn (n int) int { return n - 1 } }

fn main() {
	println(x(5))
}
