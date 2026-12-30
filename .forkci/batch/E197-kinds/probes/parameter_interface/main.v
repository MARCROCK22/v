interface Named {
	name string
}

struct User {
	name string
}

fn (v Named) tag[T](x T) string {
	return '${v.name}:${x}'
}

fn run(v Named) {
	f := v.tag[int]
	println(f(5))
}

fn main() {
	run(Named(User{'u'}))
}
