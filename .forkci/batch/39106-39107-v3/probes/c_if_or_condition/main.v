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



const x = if opt(0) or { 7 } == 7 { 'a' } else { 'b' }

fn main() {
	println(x)
}
