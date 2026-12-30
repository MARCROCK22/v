fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn some[U](v U) ?U {
	return v
}

fn run[T](x T) {
	if true {
		v, w0 := 7, true
		println(v)
		println(w0)
	}
	if v := some(x) {
		y := id(v)
		println(y)
	}
}

fn main() {
	run('s')
}
