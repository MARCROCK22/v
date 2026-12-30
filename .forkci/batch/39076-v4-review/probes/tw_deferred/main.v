fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	if o == none {
		return
	}
	defer {
		println(kind(o))
	}
}

fn plain(o ?int) {
	if o == none {
		return
	}
	defer {
		println(kind(o))
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
