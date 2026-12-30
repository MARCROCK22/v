fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn shown(v bool) string {
	return '${v}'
}

fn run[T](x T) {
	if true {
		shown, w0 := 7, true
		println(shown)
		println(w0)
	}
	f := shown
	println(f(true))
	println(x)
}

fn main() {
	run('s')
}
