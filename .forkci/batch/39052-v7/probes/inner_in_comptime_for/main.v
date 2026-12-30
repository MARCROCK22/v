fn id[U](x U) U {
	return x
}

struct P {
	a int
	b string
}

fn run[T](x T) {
	$for field in T.fields {
		w, v := true, 7
		ys := [[field.name]].map(|v| id(v))
		println(ys)
		r1 := id(v)
		println(r1)
		r2 := id(w)
		println(r2)
	}
}

fn main() {
	run(P{1, 'q'})
}
