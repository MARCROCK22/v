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

fn (r Alias) tagged(x int) string {
	return 'alias ${x}'
}

fn run[A](a A) {
	u := Alias(User{})
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
