fn same[U](x U) U {
	return x
}

fn double(n int) string {
	return 'd${n * 2}'
}

fn run(x string) {
	xs := [x]
	w, v := x, (fn (n int) string {
		return 'r${n}'
	})
	println(v(2))
	g := same(v)
	println(g(2))
	println(same(w))
}

fn main() {
	run('s')
}
