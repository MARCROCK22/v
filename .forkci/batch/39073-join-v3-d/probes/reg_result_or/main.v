fn id[T](x T) T {
	return x
}

fn run[T](o ?T, d T) {
	if o != none {
		y := id(o)
		println(y or { d })
	}
}

fn main() {
	run(?int(3), 7)
}
