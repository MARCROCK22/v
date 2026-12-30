fn id[T](x T) T {
	return x
}

fn back[T](o ?T) ?T {
	if o != none {
		return id(o)
	}
	return none
}

fn pay[T](o ?T, d T) T {
	if o == none {
		return id(d)
	}
	return id(o)
}

fn main() {
	println(back(?int(3)) or { 0 })
	println(back(?int(none)) or { 0 })
	println(pay(?int(3), 7))
	println(pay(?int(none), 7))
}
