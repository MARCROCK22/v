fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	mut x := o
	if x != none {
		for _ in 0 .. 2 {
			println(kind(x))
			x = none
		}
	}
}

fn plain(o ?int) {
	mut x := o
	if x != none {
		for _ in 0 .. 2 {
			println(kind(x))
			x = none
		}
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
