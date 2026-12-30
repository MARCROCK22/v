fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = fn (n int) int {
	v := opt(n) or { return -1 }
	return v + 1
}

fn main() {
	println('${x(0)} ${x(3)}')
}
