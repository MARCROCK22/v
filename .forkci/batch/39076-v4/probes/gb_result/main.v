fn kind[T](x T) string {
	_ = x
	return T.name
}

fn id[T](x T) T {
	return x
}

fn run[T](o ?T) {
	if o != none {
		y := id(o)
		println(y)
		println(kind(id(o)))
	}
}

fn plain(o ?int) {
	if o != none {
		y := id(o)
		println(y)
		println(kind(id(o)))
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
