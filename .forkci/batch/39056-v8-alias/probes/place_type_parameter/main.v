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

fn run[R, A](u R, a A) {
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(User{}, 5)
	run(Alias(User{}), 5)
}
