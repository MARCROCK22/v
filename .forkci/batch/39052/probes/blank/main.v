fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	_, v, _ := [x], x, 2
	y := id(v)
	println(y)
	v2, _ := x, [x]
	z := id(v2)
	println(z)
}

fn main() {
	run(1)
	run('s')
}
