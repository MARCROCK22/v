fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = fn (n int) int {
	return opt(n) or { 10 }
}

fn main() {
	println('${x(0)} ${x(3)}')
}
