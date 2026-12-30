interface Named {
	name string
}

fn (n Named) tag(x int) string {
	return '${n.name}:${x}'
}

struct User {
	name string
}

fn main() {
	v := Named(User{'u'})
	f := v.tag
	println(f(5))
}
