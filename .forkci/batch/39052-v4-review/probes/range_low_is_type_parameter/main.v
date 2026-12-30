fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v.len)
	}
	for v in x .. 5 {
		s := name_of(v)
		println(s)
		y := bigger(v, x)
		println(y)
	}
	for v in T(0) .. T(1) {
		s := name_of(v)
		println(s)
	}
}

fn main() {
	run(u8(4))
	run(i64(4))
}
