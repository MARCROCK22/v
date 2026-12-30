fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn main() {
	x := may(false) or {
		println('failed')
		3
	} + 1
	y := may(false) or { 3 } * 2
	println(x)
	println(y)
}
