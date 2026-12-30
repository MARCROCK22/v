fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T, c bool) {
	mut x := o
	if x != none {
		if c {
			x = none
		} else {
			println(kind(x))
		}
	}
}

fn plain(o ?int, c bool) {
	mut x := o
	if x != none {
		if c {
			x = none
		} else {
			println(kind(x))
		}
	}
}

fn main() {
	run(?int(3), false)
	plain(?int(3), false)
}
