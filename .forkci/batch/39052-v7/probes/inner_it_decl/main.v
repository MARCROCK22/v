fn id[U](x U) U {
	return x
}

fn name[U](_ U) string {
	return U.name
}

fn run[T](x T) {
	n, it := 1, true
	ys := [[x]].map(id(it))
	zs := [[x]].map(it)
	ks := [[x]].map(|n| n)
	println(name(ys))
	println(name(zs))
	println(name(ks))
	println(name(it))
	println(name(n))
}

fn main() {
	run('s')
	run(u8(3))
}
