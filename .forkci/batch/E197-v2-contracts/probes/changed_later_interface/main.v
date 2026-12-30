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
	mut v := Named(User{'u'})
	f := v.tag[int]
	v = Named(User{'w'})
	println(f(5))
	println(v.tag[int](5))
}
