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
		v, w0 := 7, true
		println(v)
		println(w0)
	}
	v := x
	f := fn [v] () string {
		y := id(v)
		return '${y}'
	}
	println(f())
}

fn main() {
	run('s')
}
