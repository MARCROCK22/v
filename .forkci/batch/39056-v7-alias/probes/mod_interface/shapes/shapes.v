module shapes

pub interface Named {
	name() string
}

pub fn (n Named) tagged[T](x T) string {
	return '${n.name()} ${x}'
}

pub fn run[A](n Named, a A) {
	f := n.tagged[A]
	println(f(a))
}
