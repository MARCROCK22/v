struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

struct User {
	Host
	name string
}

type Alias = User

fn (u Alias) tagged(x int) string {
	return 'own ${x}'
}

fn run(a int) {
	u := Alias(User{
		Host: Host{8}
	})
	f := u.tagged[int]
	println(f(a))
}

fn main() {
	run(5)
}
