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

fn (r Middle[T]) tagged(x int) string {
	return 'middle ${x}'
}

struct User {
	Middle[string]
}

fn run[A](a A) {
	u := User{}
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
