module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn maybe_id(ok bool) ?Id {
	if ok {
		return Id(7)
	}
	return none
}

fn res_id(ok bool) !Id {
	if ok {
		return Id(9)
	}
	return error('no')
}

pub fn run() {
	if x := maybe_id(true) {
		println(x)
	}
	if mut x := maybe_id(true) {
		x = Id(8)
		println(x)
	}
	y := maybe_id(true) or { Id(0) }
	println(y)
	z := res_id(true) or { Id(0) }
	println(z)
	println(maybe_id(true))
	println(maybe_id(false))
}
