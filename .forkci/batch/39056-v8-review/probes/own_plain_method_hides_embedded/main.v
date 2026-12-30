struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

fn (h Host) same[T](x T) T {
	return x
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

fn (h Host) many[T](x T) []T {
	return [x, x]
}

fn (h Host) maybe[T](x T, ok bool) ?T {
	return if ok { x } else { none }
}

fn (h &Host) kind[T]() string {
	return T.name
}

struct User {
	Host
	name string
}

fn (u User) tagged(x int) string {
	return 'own ${x}'
}

fn run[A](a A) {
	u := User{Host{8}, 'u'}
	println(u.tagged(1))
	f := u.Host.tagged[A]
	println(f(a))
	g := u.tagged
	println(g(2))
}

fn main() {
	run(1.5)
	run('s')
}
