struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct Middle {
	Host
}

struct Outer {
	Middle
}

fn (r Outer) tagged(x int) string {
	return 'other ${x}'
}

struct User {
	Outer
}

fn run[A](a A) {
	u := User{}
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
