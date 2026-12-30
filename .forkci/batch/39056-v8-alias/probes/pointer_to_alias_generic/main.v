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
	v := Alias(User{})
	u := &v
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
