fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn main() {
	mut calls := 0
	value := may(false) or {
		calls = 5
		+3
	}
	println(calls)
	println(value)
}
