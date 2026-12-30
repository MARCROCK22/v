interface Named {
	name string
}

fn (n Named) tag[T](x T) string {
	return '${n.name}:${x}'
}

struct User {
	name string
}

fn run[A](n Named, a A) {
	println(n.tag[A](a))
	f := n.tag[A]
	println(f(a))
}

fn main() {
	run(User{'u'}, 1.5)
	run(User{'v'}, 's')
}
