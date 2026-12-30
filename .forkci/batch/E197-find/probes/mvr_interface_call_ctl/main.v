interface Named {
	name string
}

fn (n Named) tag[T](x T) string {
	return '${n.name}:${x}'
}

struct User {
	name string
}

fn main() {
	v := Named(User{'u'})
	println(v.tag[int](5))
}
