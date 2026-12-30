fn text(n int) !string {
	return error('no ${n}')
}

const x = text(4) or { err.msg() }

fn main() {
	println(x)
}
