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
		b, w0 := 7, true
		println(b)
		println(w0)
	}
	mut ys := [x, x + x]
	ys.sort(b < a)
	println(ys)
}

fn main() {
	run('s')
}
