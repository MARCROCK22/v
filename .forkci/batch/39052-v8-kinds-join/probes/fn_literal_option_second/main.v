fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	w, v := true, fn (n int) ?string {
		return none
	}
	println(v(2) or { 'no' })
	g := id(v)
	println(g(2) or { 'no' })
	println(w)
}

fn main() {
	run(1)
	run('s')
}
