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

fn show(u User) {
	println(u.tagged(1))
}

fn run[A](a A) {
	u := User{Host{8}}
	println(u.tagged(1))
	println(a)
}

fn main() {
	show(User{Host{8}})
	run(1.5)
}
