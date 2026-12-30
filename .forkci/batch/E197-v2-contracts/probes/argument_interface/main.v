interface Named {
	name string
}

struct User {
	name string
}

fn (v Named) tag[T](x T) string {
	return '${v.name}:${x}'
}

fn use(f fn (int) string) {
	println(f(5))
}

fn main() {
	v := Named(User{'u'})
	use(v.tag[int])
}
