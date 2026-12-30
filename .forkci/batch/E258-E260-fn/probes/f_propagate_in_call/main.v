fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

fn double(n int) int {
	return n * 2
}

fn main() {
	x := double(res(3)!)
	println(x)
}
