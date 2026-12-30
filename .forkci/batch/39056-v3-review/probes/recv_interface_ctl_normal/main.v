interface Named {
	name string
}

fn (n Named) tag[T](x T) string {
	return '${n.name}:${x}'
}

struct User {
	name string
}

fn show(n Named) {
	f := n.tag[int]
	println(f(5))
}

fn main() {
	show(User{'u'})
}
