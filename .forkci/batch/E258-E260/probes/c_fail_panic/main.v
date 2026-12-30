fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

const x = res(0) or { panic('stop: ${err}') }

fn main() {
	println(x)
}
