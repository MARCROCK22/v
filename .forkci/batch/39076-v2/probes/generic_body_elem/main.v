fn elems[T](x []T) string {
	return '${T.name}:${x}'
}

fn pick[T](x T) string {
	return '${T.name}:${x}'
}

fn run[T](o ?T) {
	mut x := o
	if x != none {
		println(elems([x]))
	}
	f := fn [mut x] [T] () {
		if x != none {
			println(elems([x]))
		}
	}
	f()
	mut all := [o]
	for mut y in all {
		if y != none {
			println(elems([y]))
		}
	}
}

fn main() {
	run(?int(3))
	run(?string('a'))
}
