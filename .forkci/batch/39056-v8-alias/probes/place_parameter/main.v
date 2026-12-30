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

fn run[A](u Alias, v User, a A) {
	f := u.tagged[A]
	g := v.tagged[A]
	println(f(a) + g(a))
}

fn main() {
	run(User{}, User{}, 5)
}
