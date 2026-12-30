fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

struct P {
	a bool
	b string
}

fn run[T](x T) {
	if true {
		v, w0 := 7, true
		println(v)
		println(w0)
	}
	$for field in T.fields {
		v, w := x.$(field.name), field.name
		println(v)
		println(w)
	}
}

fn main() {
	run(P{true, 'q'})
}
