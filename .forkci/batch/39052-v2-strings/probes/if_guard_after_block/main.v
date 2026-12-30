fn id[T](x T) T {
	return x
}

fn some[T](x T) ?T {
	return x
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	if v := some(x) {
		y := id(v)
		println(y)
	}
	for v in [x, x] {
		y := id(v)
		println(y)
	}
}

fn main() {
	run(1)
	run('s')
}
