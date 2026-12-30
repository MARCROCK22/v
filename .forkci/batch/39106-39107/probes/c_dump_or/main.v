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



const x = dump(opt(0) or { 7 })

fn main() {
	println(x)
}
