fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn main() {
	mut a := 7
	p := &a
	mut list := []int{}
	unsafe {
		list << may(false) or {
			println('failed')
			3
		}
		*p = 5
		println(list)
	}
	println(a)
}
