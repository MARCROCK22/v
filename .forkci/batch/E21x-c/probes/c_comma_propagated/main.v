fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn main() {
	values := [may(true)!, may(true)!]
	println(values)
}
