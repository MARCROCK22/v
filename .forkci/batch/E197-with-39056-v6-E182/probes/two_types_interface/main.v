interface Named {
	name string
}

struct User {
	name string
}

fn (v Named) tag[T](x T) string {
	return '${v.name}:${x}'
}

fn main() {
	v := Named(User{'u'})
	f := v.tag[int]
	g := v.tag[string]
	println(f(5))
	println(g('x'))
}
