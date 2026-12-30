struct Middle {
	Host
}

fn (m Middle) tagged[T](x T) string {
	return 'middle ${x}'
}

struct User {
	Middle
	name string
}

struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

fn (h Host) first[T](xs []T) T {
	return xs[0]
}

fn run(a int) {
	u := User{
		Middle: Middle{
			Host: Host{8}
		}
	}
	f := u.tagged[int]
	println(f(a))
}

fn main() {
	run(5)
}
