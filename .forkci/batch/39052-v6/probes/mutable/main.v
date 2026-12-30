fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	mut v, mut w := x, [x]
	v = id(v)
	w << v
	y := id(w)
	println(y)
	z := id(v)
	println(z)
}

fn main() {
	run(1)
	run('s')
}
