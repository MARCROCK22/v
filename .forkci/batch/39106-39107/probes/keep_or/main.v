fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn res(n int) !int {
	if n > 0 {
		return n
	}
	return error('no')
}

const a = opt(0) or { 3 }
const b = opt(2)
const c = res(0) or { if yes() { 8 } else { 9 } }

fn yes() bool {
	return true
}

fn main() {
	println(a)
	println(b)
	println(c)
}
