fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

fn main() {
	x := res(0)!
	println(x)
}
