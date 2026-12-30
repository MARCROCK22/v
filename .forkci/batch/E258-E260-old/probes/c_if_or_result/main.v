fn yes() bool {
	return true
}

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



const x = if yes() { res(3) or { 7 } } else { 0 }

fn main() {
	println(x)
}
