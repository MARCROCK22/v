fn text(n int) !string {
	return error('no ${n}')
}

fn main() {
	x := text(4) or { err.msg() }
	println(x)
}
