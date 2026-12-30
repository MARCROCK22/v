fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn main() {
	values := [
		may(false) or {
			println('failed')
			3
		}
		-2
		-3
	]
	println(values)
}
