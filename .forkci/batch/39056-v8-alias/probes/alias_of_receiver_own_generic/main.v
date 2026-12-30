struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct User {
	Host
}

fn (r User) tagged(x int) string {
	return 'own ${x}'
}

type Alias = User

fn run[A](a A) {
	u := Alias(User{})
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
