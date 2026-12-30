fn id[U](x U) U {
	return x
}

fn fails[U](x U) !U {
	return error('no ${x}')
}

fn run[T](x T) {
	n, err := 1, true
	y := fails(x) or {
		e := id(err)
		println(e.msg())
		x
	}
	println(y)
	if z := fails(x) {
		println(z)
	} else {
		e := id(err)
		println(e.msg())
	}
	r1 := id(err)
	println(r1)
	r2 := id(n)
	println(r2)
}

fn main() {
	run('s')
}
