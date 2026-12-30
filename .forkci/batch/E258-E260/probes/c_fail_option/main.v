fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = opt(0)?

fn main() {
	println(x)
}
