fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

fn main() {
	x := fn (n int) !int {
		return res(n) or { return error('outer ${err}') }
	}
	println(x(0) or {
		println(err)
		1
	})
}
