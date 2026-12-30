fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	for v in 0 .. 2 {
		y := id(v)
		println(y)
	}
}

fn main() {
	run(1)
	run('s')
}
