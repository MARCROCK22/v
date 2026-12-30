struct Box[B] {
	value B
}

type IntBox = Box[int]

fn (r Box[B]) tagged[T](x T) string {
	return 'box ${x} ${T.name}'
}

fn (r IntBox) tagged[T](x T) string {
	return 'alias ${x} ${T.name}'
}

fn run[A](a A) {
	u := IntBox(Box[int]{})
	println(u.tagged[A](a))
}

fn main() {
	run(5)
}
