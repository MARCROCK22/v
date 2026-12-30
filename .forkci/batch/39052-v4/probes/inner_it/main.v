fn id[U](x U) U {
	return x
}

fn run[T](x T) {
	n, it := 1, true
	xs := [[x], [x, x]]
	println(xs.map(id(it)))
	println(xs.filter(id(it).len > 1))
	println(xs.any(id(it).len > 2))
	println(xs.all(id(it).len > 0))
	println(xs.count(id(it).len > 1))
	r1 := id(it)
	println(r1)
	r2 := id(n)
	println(r2)
}

fn main() {
	run('s')
}
