fn id[T](x T) T {
	return x
}

fn run[T](o ?T) {
	mut y := ?T(none)
	if o != none {
		y = id(o)
	}
	w := y or { return }
	println(w)
}

fn plain(o ?int) {
	mut y := ?int(none)
	if o != none {
		y = id(o)
	}
	w := y or { return }
	println(w)
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
