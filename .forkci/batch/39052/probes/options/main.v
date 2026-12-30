fn id[T](x T) T {
	return x
}

fn some[T](x T, ok bool) ?T {
	return if ok { x } else { none }
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	v, w := some(x, true) or { x }, some([x], false) or { [x, x] }
	y := id(v)
	println(y)
	z := id(w)
	println(z)
}

fn main() {
	run(1)
	run('s')
}
