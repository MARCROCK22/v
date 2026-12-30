struct Host {
	offset int
}

fn (h Host) tagged[T](x T) string {
	return 'host ${h.offset} ${x} ${T.name}'
}

struct User[T] {
	Host
	item T
}

fn (r User[T]) tagged(x int) string {
	return 'own ${x}'
}

fn run[A](a A) {
	u := User[string]{}
	f := u.tagged[A]
	println(f(a))
}

fn main() {
	run(5)
}
