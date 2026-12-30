fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no')
}

const x = opt(0) or { dump(3) }

fn main() {
	println(x)
}
