fn id[T](x T) T {
	return x
}

interface Named {
	name() string
}

struct A {}

fn (a A) name() string {
	return 'A'
}

type Num = int | string

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	v, w := Named(A{}), Num(x)
	y := id(v)
	println(y.name())
	z := id(w)
	println(z is int)
}

fn main() {
	run(1)
	run('s')
}
