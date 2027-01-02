import show

interface Named {
	name string
}

fn (n Named) hello() string {
	return 'hello ${n.name}'
}

struct User {
	name string
}

fn main() {
	println(show.hello(Named(User{'ann'})))
}
