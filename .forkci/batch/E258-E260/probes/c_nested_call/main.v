fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = opt(opt(0) or { -2 }) or { 3 }

fn main() {
	println(x)
}
