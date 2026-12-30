fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

const x = fn (n int) !int {
	return res(n) or { return error('outer ${err}') }
}

fn main() {
	println(x(0) or {
		println(err)
		1
	})
}
