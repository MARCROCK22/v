fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = opt(0) or {
	println('body')
	5
}

fn main() {
	println(x)
}
