fn id[T](x T) T {
	return x
}

type Id = int

fn name[T](_ T) string {
	return T.name
}

fn run[T](x T) {
	v := Id(1)
	w := x
	println(name(v))
	println(name(w))
	l := [Id(1)]
	m := [x]
	println(name(l))
	println(name(m))
}

fn main() {
	run(1)
	run('s')
	run(Id(2))
}
