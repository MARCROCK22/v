struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct Middle[T] {
	Host
	item T
}

struct User {
	Middle[string]
}

fn run() {
	u := User{}
	f := u.tagged[int]
	println(f(5))
}

fn main() {
	run()
}
