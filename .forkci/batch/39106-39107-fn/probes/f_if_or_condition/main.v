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
	x := if opt(0) or { 7 } == 7 { 'a' } else { 'b' }
	println(x)
}
