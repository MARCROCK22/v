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
	println(v.tag[int](5))
	println(v.tag('x'))
}
