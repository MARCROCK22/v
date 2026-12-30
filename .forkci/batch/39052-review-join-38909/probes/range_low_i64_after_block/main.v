fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn run[T](x T, n i64) {
	if true {
		v := [x]
		println(v.len)
	}
	for v in n - 1 .. n {
		s := name_of(v)
		println(s)
		y := bigger(v, n)
		println(y)
		break
	}
}

fn main() {
	run(1, 5000000000)
}
