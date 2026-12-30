struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct User {
	Host
}

type One = User
type Two = One

fn (r One) tagged(x int) string {
	return 'own ${x}'
}

fn run[A](a A) {
	u := Two(One(User{}))
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
