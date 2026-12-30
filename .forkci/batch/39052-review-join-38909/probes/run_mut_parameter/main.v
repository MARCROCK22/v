fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

fn change[T](mut x T, mut xs []T) {
	if true {
		v := 1
		println(v)
	}
	v, w := x, xs.clone()
	y := id(v)
	z := id(w)
	println(y)
	println(z)
	xs << v
	x = z[0]
}

fn main() {
	mut a := 'a'
	mut b := ['b']
	change(mut a, mut b)
	println(a)
	println(b)
}
