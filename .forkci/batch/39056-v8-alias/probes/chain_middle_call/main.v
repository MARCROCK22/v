struct Host {
	offset int
}

struct User {
	Host
}

type One = User
type Two = One

fn (r User) tagged[T](x T) string {
	return 'user ${x} ${T.name}'
}

fn (r One) tagged[T](x T) string {
	return 'one ${x} ${T.name}'
}

fn run[A](a A) {
	u := Two(One(User{}))
	println(u.tagged[A](a))
}

fn main() {
	run(5)
}
