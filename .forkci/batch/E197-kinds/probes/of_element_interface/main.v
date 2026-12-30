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
	vs := [Named(User{'w'}), Named(User{'u'})]
	f := vs[1].tag[int]
	println(f(5))
}
