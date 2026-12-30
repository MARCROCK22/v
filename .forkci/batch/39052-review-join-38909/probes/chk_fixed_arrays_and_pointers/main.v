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
		v, w := 1, 's'
		println('${v} ${w}')
	}
	v, w := [x, x]!, &x
	y := id(v)
	z := id(w)
	println(y[1] == x)
	println(*z == x)
	mut p, q := unsafe { &v[0] }, v.len
	println(unsafe { *p } == x)
	println(id(q))
}

fn main() {
	run('s')
	run(2.5)
}
