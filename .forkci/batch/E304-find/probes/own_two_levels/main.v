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

struct Outer {
	User
}

fn run[A](a A) {
	o := Outer{User{Host{8}}}
	println(o.tagged(1))
	println(a)
}

fn main() {
	run(1.5)
}
