fn id[U](x U) U {
	return x
}

fn run[T](x T) {
	w, v := true, 7
	ys := [[x]].map(|v| id(v).map(|w| id(w)))
	println(ys)
	zs := [[x]].map(|v| id(v).map(id(it)))
	println(zs)
	r1 := id(v)
	println(r1)
	r2 := id(w)
	println(r2)
}

fn main() {
	run('s')
}
