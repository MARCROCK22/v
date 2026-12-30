struct Host {
	offset int
}

struct User {
	Host
}

type Alias = User

fn (r User) tagged[T](x T) string {
	return 'user ${x} ${T.name}'
}

fn (r Alias) tagged[T](x T) string {
	return 'alias ${x} ${T.name}'
}

fn make() Alias {
	return Alias(User{})
}

fn run[A](a A) {
	f := make().tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
