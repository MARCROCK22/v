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
	println(id(a) == [x])
	z := id(w)
	println(z)
}

fn main() {
	run(1)
	run('s')
}
