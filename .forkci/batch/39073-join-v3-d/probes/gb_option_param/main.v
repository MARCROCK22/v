fn opt[T](x ?T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		println(opt(o))
	}
	println(opt(o))
}

fn plain(o ?int) {
	if o != none {
		println(opt(o))
	}
	println(opt(o))
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
