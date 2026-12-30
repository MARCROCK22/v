fn id[T](x T) T {
	return x
}

fn run(x string) {
	if true {
		v := [x]
		println(v)
	}
	v, w := x, 1
	y := id(v)
	println(y)
	z := id(w)
	println(z)
}

fn main() {
	run('s')
}
