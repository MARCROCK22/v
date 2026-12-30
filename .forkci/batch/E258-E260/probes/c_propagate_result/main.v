fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

const x = res(3)!

fn main() {
	println(x)
}
