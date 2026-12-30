fn id[T](x T) T {
	return x
}

fn run[T](x T) {
	a, b := x, [x]
	if true {
		b2, a2 := a, b
		p := id(b2)
		q := id(a2)
		println(p)
		println(q)
	}
	if true {
		c := a
		a3, c2 := [c], c
		r := id(a3)
		s := id(c2)
		println(r)
		println(s)
	}
	t := id(b)
	println(t)
}

fn main() {
	run(1)
	run('s')
}
