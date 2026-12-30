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

fn run() {
	u := Two(One(User{}))
	f := u.tagged[int]
	println(f(5))
}

fn main() {
	run()
}
