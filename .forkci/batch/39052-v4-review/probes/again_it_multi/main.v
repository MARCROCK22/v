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
		it, w0 := 7, true
		println(it)
		println(w0)
	}
	ys := [x].map(id(it))
	println(ys)
}

fn main() {
	run('s')
}
