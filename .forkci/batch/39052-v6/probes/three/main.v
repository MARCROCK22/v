fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	a, v, w := [x], x, true
	y := id(v)
	println(y)
	same := id(a) == [x]
	println(same)
	z := id(w)
	println(z)
}

fn main() {
	run(1)
	run('s')
}
