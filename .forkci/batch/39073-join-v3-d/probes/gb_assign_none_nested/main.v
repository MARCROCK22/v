fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	mut x := o
	if x != none {
		if kind(x) == 'int' {
			x = none
		}
	}
	println(kind(x))
}

fn plain(o ?int) {
	mut x := o
	if x != none {
		if kind(x) == 'int' {
			x = none
		}
	}
	println(kind(x))
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
