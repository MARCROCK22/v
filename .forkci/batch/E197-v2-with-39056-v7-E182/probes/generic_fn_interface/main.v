interface Named {
	name string
}

struct User {
	name string
}

fn (v Named) tag[T](x T) string {
	return '${v.name}:${x}'
}

fn run[T](x T) {
	v := Named(User{'u'})
	f := v.tag[T]
	println(f(x))
}

fn main() {
	run(5)
	run('x')
}
