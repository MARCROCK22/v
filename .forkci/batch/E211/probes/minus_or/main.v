fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn main() {
	a := 7
	println(may(false) or { a - -1 })
}
