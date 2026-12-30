fn id[U](x U) U {
	return x
}

fn run[T](x T) {
	w, v := true, 7
	b, a := 'q', 1.5
	ys := [[x]].map(|v| id(v))
	zs := [x, x + x].sorted(id(a) > id(b))
	println(ys)
	println(zs)
	r1 := id(v)
	println(r1)
	r2 := id(w)
	println(r2)
	r3 := id(a)
	println(r3)
	r4 := id(b)
	println(r4)
}

fn main() {
	run('s')
	run(3)
}
