struct Box[B] {
	value B
}

type IntBox = Box[int]

fn (r IntBox) tagged[T](x T) string {
	return 'alias ${x} ${T.name}'
}

fn (r Box[B]) tagged[T](x T) string {
	return 'box ${x} ${T.name}'
}

fn run[A](a A) {
	u := Box[int]{}
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
