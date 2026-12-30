fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		t := spawn kind(o)
		println(t.wait())
	}
}

fn plain(o ?int) {
	if o != none {
		t := spawn kind(o)
		println(t.wait())
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
