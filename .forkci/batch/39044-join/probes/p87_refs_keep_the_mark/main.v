fn slot(mut a &[]int) string {
	return a.str()
}

fn plain(a &[]int) string {
	return a.str()
}

fn main() {
	mut a := [1, 2]
	mut p := &a
	println(p.str())
	println(slot(mut p))
	println(plain(p))
	println(plain(&a))
	mut refs := [p]
	for mut r in refs {
		println(r.str())
	}
}
