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

fn (r HostAlias) tagged(x int) string {
	return 'alias ${x}'
}

fn main() {
	u := User{}
	f := u.tagged[int]
	println(f(5))
}
