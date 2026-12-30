struct Host {
	offset int
}

struct User {
	Host
}

type One = User
type Two = One

fn (r One) tagged[T](x T) string {
	return 'one ${x} ${T.name}'
}

fn (r Two) tagged[T](x T) string {
	return 'two ${x} ${T.name}'
}

fn (r User) tagged[T](x T) string {
	return 'user ${x} ${T.name}'
}

fn run[A](a A) {
	u := Two(One(User{}))
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
