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
		v, w := field.name, 2
		t2 := id(v)
		println(t2)
		t3 := id(w)
		println(t3)
	}
}

fn main() {
	run(P{1, 'q'})
}
