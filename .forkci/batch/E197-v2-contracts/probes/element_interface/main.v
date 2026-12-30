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
	fs := [v.tag[int]]
	println(fs[0](5))
}
