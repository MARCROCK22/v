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
		v := 7
		println(v)
	}
	v := [x]
	println(typeof(v).name)
}

fn main() {
	run('s')
}
