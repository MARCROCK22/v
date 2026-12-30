fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn run[T](x T, n int) {
	if true {
		v := [x]
		println(v.len)
	}
	for v in 0 .. 3 {
		s := name_of(v)
		println(s)
		y := bigger(v, n)
		println(y)
		break
	}
}

fn main() {
	run(1, 7)
}
