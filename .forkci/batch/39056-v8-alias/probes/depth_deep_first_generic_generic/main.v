struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct Deep {
	Host
}

struct Near {
	n int
}

fn (r Near) tagged[T](x T) string {
	return 'near ${x} ${T.name}'
}

struct User {
	Deep
	Near
}

fn run[A](a A) {
	u := User{}
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
