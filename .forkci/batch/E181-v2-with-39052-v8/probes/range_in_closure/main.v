fn id[T](x T) T {
	return x
}

fn name[T](_ T) string {
	return T.name
}

fn run[T](x T, n i64) {
	if true {
		v := [x]
		println(name(v))
	}
	f := fn [n] () {
		for v in 0 .. n {
			y := id(v)
			println(y)
			println(name(y))
		}
	}
	f()
	for v in 0 .. 1 {
		for w in v .. 2 {
			y := id(w)
			println(name(y))
		}
	}
}

fn main() {
	run('s', 1)
	run(1.5, 1)
}
