fn id[T](x T) T {
	return x
}

type Id = int

fn name[T](_ T) string {
	return T.name
}

fn run[T](x T) {
	if true {
		v := [x]
		println(name(v))
	}
	v, w := Id(1), x
	println(name(v))
	println(name(w))
	l, m := [Id(1)], [x]
	println(name(l))
	println(name(m))
}

fn main() {
	run(1)
	run('s')
	run(Id(2))
}
