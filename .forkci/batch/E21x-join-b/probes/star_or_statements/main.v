fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn get(p &int, flag bool) {
	mut calls := 0
	value := if flag {
		calls = may(false) or {
			println('failed')
			3
		}
		*p
	} else {
		100
	}
	println(calls)
	println(value)
}

fn main() {
	a := 7
	get(&a, true)
	get(&a, false)
}
