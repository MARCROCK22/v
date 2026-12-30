fn id[T](x T) T {
	return x
}

fn pair[T](x T) (T, []T) {
	return x, [x]
}

fn run[T](x T) {
	if true {
		v := [x]
		w := x
		t1 := id(v)
		println(t1)
		t2 := id(w)
		println(t2)
	}
	v, w := pair(x)
	y := id(v)
	println(y)
	z := id(w)
	println(z)
}

fn main() {
	run(1)
	run('s')
}
