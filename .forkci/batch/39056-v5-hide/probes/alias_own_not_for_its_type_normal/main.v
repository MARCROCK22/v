struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct User {
	Host
}

type Alias = User

fn (r Alias) tagged(x int) string {
	return 'own ${x}'
}

fn run() {
	u := User{}
	f := u.tagged[int]
	println(f(5))
}

fn main() {
	run()
}
