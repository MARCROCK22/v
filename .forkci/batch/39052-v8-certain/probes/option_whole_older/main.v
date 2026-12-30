fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	if x == x {
		v := [x]
		println(v.len)
	}
	o := ?int(5)
	w, v := true, o
	r := id(v)
	println(r or { 0 })
	println(w)
}

fn main() {
	run(1)
	run('s')
}
