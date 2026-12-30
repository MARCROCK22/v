struct Box[B] {
	value B
}

type IntBox = Box[int]

fn (r Box[int]) tagged[T](x T) string {
	return 'instance ${x} ${T.name}'
}

fn run[A](a A) {
	u := Box[int]{}
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
