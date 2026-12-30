fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

type Size = u16

fn run[T](x T, n Size) {
	if true {
		v := [x]
		println(v.len)
	}
	for v in 0 .. n {
		s := name_of(v)
		println(s)
		y := bigger(v, n)
		println(y)
		break
	}
}

fn main() {
	run(1, Size(9))
}
