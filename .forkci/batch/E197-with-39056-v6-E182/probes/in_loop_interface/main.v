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
	mut fs := []fn (int) string{}
	for v in [Named(User{'u'}), Named(User{'w'})] {
		fs << v.tag[int]
	}
	for f in fs {
		println(f(5))
	}
}
