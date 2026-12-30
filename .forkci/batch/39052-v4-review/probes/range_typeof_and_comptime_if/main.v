fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn run[T](x T, n int) {
	if true {
		v := [x]
		println(typeof(v).name)
	}
	for v in 0 .. n {
		println(typeof(v).name)
		w := v
		println(typeof(w).name)
		xs := [v]
		println(typeof(xs).name)
	}
}

fn main() {
	run('s', 1)
}
