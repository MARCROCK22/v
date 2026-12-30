fn id[T](x T) T {
	return x
}

struct P {
	n int
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	v, w := P{3}, &P{4}
	y := id(v)
	println(y.n)
	z := id(w)
	println(z.n)
	q, r := &v, *w
	q2 := id(q)
	r2 := id(r)
	println(q2.n)
	println(r2.n)
}

fn main() {
	run(1)
	run('s')
}
