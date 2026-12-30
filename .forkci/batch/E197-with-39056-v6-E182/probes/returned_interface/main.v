interface Named {
	name string
}

struct User {
	name string
}

fn (v Named) tag[T](x T) string {
	return '${v.name}:${x}'
}

fn make() fn (int) string {
	v := Named(User{'u'})
	return v.tag[int]
}

fn main() {
	f := make()
	println(f(5))
}
