module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn maybe(ok bool) ?Id {
	if ok {
		return Id(7)
	}
	return none
}

pub fn show() {
	if x := maybe(true) {
		println(x)
	}
	y := maybe(false) or { Id(8) }
	println(y)
	z := maybe(true) or { return }
	println('${z}')
}
