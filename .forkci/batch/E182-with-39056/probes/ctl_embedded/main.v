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

fn run(a string) {
	u := User{
		Host: Host{8}
		name: 'u'
	}
	f := u.tagged[string]
	println(f(a))
}

fn main() {
	run('s')
}
