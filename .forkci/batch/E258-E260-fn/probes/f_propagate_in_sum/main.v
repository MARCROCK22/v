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

fn main() {
	x := res(3)! + opt(4)?
	println(x)
}
