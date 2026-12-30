fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn count() int {
	println('count')
	return 10
}

fn main() {
	value := may(false) or {
		count()
		-1
	}
	println(value)
}
