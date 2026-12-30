fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn two[U](v U) ?(U, []U) {
	return v, [v]
}

fn run[T](x T) {
	if true {
		v, w0 := 7, true
		println(v)
		println(w0)
	}
	if v, w := two(x) {
		y := id(v)
		println(y)
		z := id(w)
		println(z)
	}
}

fn main() {
	run('s')
}
