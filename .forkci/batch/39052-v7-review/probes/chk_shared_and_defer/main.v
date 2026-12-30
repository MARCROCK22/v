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
	v, w := x, [x]
	defer {
		y := id(v)
		z := id(w)
		println('${y} ${z}')
	}
	if true {
		k, n := [w], v
		y := id(k)
		z := id(n)
		println('${y} ${z}')
	}
}

fn main() {
	run('s')
	run(2)
}
