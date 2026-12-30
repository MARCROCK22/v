fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

fn yes() bool {
	return true
}

fn main() {
	x := if yes() {
		mut n := 0
		for i in 0 .. 4 {
			n += res(i) or { err.msg().len }
		}
		n
	} else {
		0
	}
	println(x)
}
