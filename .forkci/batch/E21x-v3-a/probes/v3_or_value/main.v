fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn main() {
	a := [1, 2]
	b := [10, 20]
	c := [100, 200]
	values := [
		may(false) or { a[1] }
			+ b[0]
			+ 1
		-1
	]
	println(values)
}
