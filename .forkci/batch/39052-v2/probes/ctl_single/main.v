fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	v := x
	w := 1
	y := id(v)
	println(y)
	z := id(w)
	println(z)
}

fn main() {
	run(1)
	run('s')
}
