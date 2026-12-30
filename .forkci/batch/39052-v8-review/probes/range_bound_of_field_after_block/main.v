fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

struct P {
	a u8
	b i64
}

fn run[T](x T) {
	if true {
		v := 'a'
		println(v)
	}
	$for field in T.fields {
		for v in x.$(field.name) .. 5 {
			s := name_of(v)
			println(s)
			y := id(v)
			println(y)
		}
	}
}

fn main() {
	run(P{4, 4})
}
