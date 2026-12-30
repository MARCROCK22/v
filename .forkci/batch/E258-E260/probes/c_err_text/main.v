fn text(n int) !string {
	return error('no ${n}')
}

const x = text(4) or { 'failed: ${err}' }

fn main() {
	println(x)
}
