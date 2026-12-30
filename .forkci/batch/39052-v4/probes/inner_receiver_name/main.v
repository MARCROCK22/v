fn id[U](x U) U {
	return x
}

fn run[T](x T) {
	v, a := [[x]], [[x], [x, x]]
	ys := v.map(|v| id(v))
	println(ys)
	println(a.sorted(a.len > b.len))
	r1 := id(v)
	println(r1)
	r2 := id(a)
	println(r2)
}

fn main() {
	run('s')
}
