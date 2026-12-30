struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return '${h.offset}:${x}'
}

fn (h &Host) by_ref[T](x T) string {
	return '${h.offset}&${x}'
}

fn (mut h Host) add[T](xs []T) int {
	h.offset += xs.len
	return h.offset
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

struct User {
	Host
	name string
}

struct Deep {
	User
	n int
}

fn run[A](a A) {
	u := User{
		Host: Host{8}
		name: 'u'
	}
	f := u.tagged[A]
	println(f(a))
	d := Deep{
		User: u
	}
	g := d.tagged[[]A]
	println(g([a]))
}

fn main() {
	run(1.5)
	run('s')
}
