struct Host {
	n int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${x}'
}

struct User {
	Host
}

fn (u User) tagged(x int) string {
	return 'own ${x}'
}

fn run[A](u User, a A) {
	println(u.tagged(1))
	println(a)
}

fn main() {
	run(User{Host{8}}, 1.5)
}
