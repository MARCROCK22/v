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

fn run[A](a A) {
	u := User{Host{8}}
	println(u.tagged(1))
	println(u.Host.tagged(1))
	println(a)
}

fn main() {
	run(1.5)
}
