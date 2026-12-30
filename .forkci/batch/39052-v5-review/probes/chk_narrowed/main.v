fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

type Sum = int | string

fn run[T](x T, s Sum) {
	if true {
		v := [x]
		println(v.len)
	}
	if s is string {
		v, w := s, s.len
		println(name_of(v))
		y := id(v)
		println(y)
		z := id(w)
		println(z)
	}
	match s {
		string {
			v, w := s, [s]
			y := id(v)
			println(y)
			z := id(w)
			println(z)
		}
		else {}
	}
}

fn main() {
	run(1, 'ab')
}
