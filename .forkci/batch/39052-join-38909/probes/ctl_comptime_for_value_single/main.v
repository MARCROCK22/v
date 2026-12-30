fn id[T](x T) T {
	return x
}

struct P {
	a int
	b string
}

fn run[T](x T) {
	if true {
		v := [1]
		t1 := id(v)
		println(t1)
	}
	$for field in T.fields {
		v := x.$(field.name)
		w := [x.$(field.name)]
		y := id(v)
		println(y)
		z := id(w)
		println(z)
	}
}

fn main() {
	run(P{1, 'q'})
}
