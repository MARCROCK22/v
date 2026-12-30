struct Host {
	offset int
}

type HostAlias = Host

struct User {
	HostAlias
}

fn (r Host) tagged[T](x T) string {
	return 'host ${x} ${T.name}'
}

fn (r HostAlias) tagged[T](x T) string {
	return 'alias ${x} ${T.name}'
}

fn run[A](a A) {
	u := User{}
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
