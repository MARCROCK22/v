fn may(ok bool) !int {
	if !ok {
		return error('no')
	}
	return 40
}

fn get(p &int, ok bool) {
	mut calls := 0
	value := may(ok) or {
		calls = 3
		*p
	}
	println(calls)
	println(value)
}

fn main() {
	a := 7
	get(&a, false)
	get(&a, true)
}
