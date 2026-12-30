fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

fn double(n int) int {
	return n * 2
}

const x = double(res(3)!)

fn main() {
	println(x)
}
