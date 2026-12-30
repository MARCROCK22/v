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

fn run() {
	u := Alias(User{})
	f := u.tagged[int]
	println(f(5))
}

fn main() {
	run()
}
