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
	Near
	Deep
}

fn run() {
	u := User{}
	f := u.tagged[int]
	println(f(5))
}

fn main() {
	run()
}
