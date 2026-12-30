fn id[T](x T) T {
	return x
}

fn run[A, B](a A, b B) {
	if true {
		p := [b]
		q := [a]
		r := id(p)
		s := id(q)
		println('${r} ${s}')
	}
	p, q := a, b
	y := id(p)
	z := id(q)
	println('${y} ${z}')
	q2, p2 := p, q
	r := id(q2)
	s := id(p2)
	println('${r} ${s}')
}

fn main() {
	run(1, 's')
	run('s', 1)
	run(1.5, true)
}
