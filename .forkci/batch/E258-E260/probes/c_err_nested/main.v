fn text(n int) !string {
	return error('no ${n}')
}

const x = text(1) or { err.msg() + '/' + (text(2) or { err.msg() }) + '/' + err.msg() }

fn main() {
	println(x)
}
