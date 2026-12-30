type Id = int

fn (r Id) tagged[T](x T) string {
	return 'id ${x} ${T.name}'
}

fn run[A](a A) {
	u := Id(3)
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
