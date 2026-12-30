fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn main() {
	value := may(false) or {
		println('failed')
		-1
	}
	println(value)
}
