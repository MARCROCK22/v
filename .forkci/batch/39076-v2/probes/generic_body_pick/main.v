fn elems[T](x []T) string {
	return '${T.name}:${x}'
}

fn pick[T](x T) string {
	return '${T.name}:${x}'
}

fn run[T](o ?T) {
	mut x := o
	if x != none {
		println(pick(x))
	}
	f := fn [mut x] [T] () {
		if x != none {
			println(pick(x))
		}
	}
	f()
	mut all := [o]
	for mut y in all {
		if y != none {
			println(pick(y))
		}
	}
}

fn main() {
	run(?int(3))
	run(?string('a'))
}
