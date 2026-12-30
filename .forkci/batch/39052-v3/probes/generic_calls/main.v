fn id[T](x T) T {
	return x
}

fn twice[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	if true {
		v := {
			'k': x
		}
		println(v['k'])
	}
	v, w := twice(x), id(x)
	y := id(v)
	println(y)
	z := twice(w)
	println(z)
	n := twice(v)
	println(n)
}

fn main() {
	run(1)
	run('s')
}
