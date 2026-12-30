fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn main() {
	mut message := ''
	value := may(false) or {
		message = err.msg()
		-1
	}
	println(message)
	println(value)
}
