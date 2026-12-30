fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no ${n}')
}

const x = fn (n int) !int {
	return res(n)! + 1
}

fn main() {
	println('${x(3) or { 0 }} ${x(0) or { -1 }}')
}
