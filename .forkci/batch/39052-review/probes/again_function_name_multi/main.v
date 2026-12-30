fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn twice[U](v U) U {
	return v + v
}

fn run[T](x T) {
	if true {
		twice, w0 := 7, true
		println(twice)
		println(w0)
	}
	y := twice(x)
	println(y)
}

fn main() {
	run('s')
}
