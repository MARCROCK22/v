fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn each[U](xs []U, f fn (U) U) []U {
	mut out := []U{}
	for e in xs {
		out << f(e)
	}
	return out
}

fn run[T](x T) {
	if true {
		v, w0 := 7, true
		println(v)
		println(w0)
	}
	ys := each([x], |v| id(v))
	println(ys)
}

fn main() {
	run('s')
}
