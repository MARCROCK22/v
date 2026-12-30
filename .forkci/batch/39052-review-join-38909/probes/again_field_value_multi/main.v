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
		v := x.$(field.name)
		y := id(v)
		println(y)
		println(typeof(v).name)
	}
}

fn main() {
	run(P{true, 'q'})
}
