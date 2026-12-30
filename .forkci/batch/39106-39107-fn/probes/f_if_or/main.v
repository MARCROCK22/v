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



fn main() {
	x := if yes() { opt(0) or { 7 } } else { 0 }
	println(x)
}
