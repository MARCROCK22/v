fn id[U](x U) U {
	return x
}

fn run[T](x T) {
	w, v := true, [x]
	f := fn [v] () int {
		y := id(v)
		return y.len
	}
	println(f())
	g := fn (w []string) []string {
		return id(w)
	}
	println(g(['q']))
	r1 := id(w)
	println(r1)
	r2 := id(v)
	println(r2)
}

fn main() {
	run('s')
}
