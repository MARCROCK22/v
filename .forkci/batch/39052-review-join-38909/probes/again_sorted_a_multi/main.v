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
		a, w0 := 7, true
		println(a)
		println(w0)
	}
	ys := [x, x + x].sorted(a > b)
	println(ys)
	zs := id([x, x + x].sorted(a > b))
	println(zs)
	ks := [x, x + x].sorted(id(a) > id(b))
	println(ks)
}

fn main() {
	run('s')
}
