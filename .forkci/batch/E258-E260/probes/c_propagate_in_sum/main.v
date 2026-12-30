fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = res(3)! + opt(4)?

fn main() {
	println(x)
}
