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

fn run[A](a A) {
	us := [Alias(User{})]
	vs := [User{}]
	f := us[0].tagged[A]
	g := vs[0].tagged[A]
	println(f(a) + g(a))
}

fn main() {
	run(5)
}
