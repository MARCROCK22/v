const first = 1
const last = 3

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
	for v in first .. n {
		println(name(v))
	}
	for v in first .. last {
		println(name(v))
	}
	for v in n .. last {
		y := id(v)
		println(y)
		println(name(y))
	}
}

fn main() {
	run('s', 2)
	run(u8(1), 2)
}
