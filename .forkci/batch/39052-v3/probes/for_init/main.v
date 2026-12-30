fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	for i, v := 0, x; i < 2; i++ {
		y := id(v)
		println(y)
	}
}

fn main() {
	run(1)
	run('s')
}
