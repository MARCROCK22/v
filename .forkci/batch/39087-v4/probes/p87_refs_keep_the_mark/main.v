fn plain(a &[]int) string {
	return a.str()
}

fn main() {
	mut a := [1, 2]
	mut p := &a
	p << 3
	println(p.str())
	println(plain(p))
	println(plain(&a))
	mut f := [1, 2]!
	q := unsafe { &f }
	println(q.str())
	println(q)
}
